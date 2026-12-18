#!/usr/bin/env python3
"""
validate.py — 게임을 켜지 않고 미리 오류를 잡는다.

검사 항목
  1) 모든 JSON 이 문법적으로 올바른가
  2) mcfunction 안에서 호출하는 function 이 실제로 존재하는가  ← 오타 잡기의 핵심
  3) 참조하는 loot_table / predicate / item_modifier / 태그가 존재하는가
  4) 폴더 이름이 1.21+ 규칙(단수형)을 따르는가
  5) 명령어 길이가 32500자를 넘지 않는가
  6) 흔한 실수 패턴 (execute as 뒤에 at 누락, 통계 점수 리셋 누락 등)

사용법
  python3 tools/validate.py
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DP = ROOT / "datapack/study_room"
RP = ROOT / "resourcepack/study_room"
LIMIT = 32500

errors: list[str] = []
warnings: list[str] = []

# 1.21 부터 단수형이 된 폴더들 (복수형이면 로드되지 않는다)
PLURAL_MISTAKES = {
    "functions": "function",
    "advancements": "advancement",
    "loot_tables": "loot_table",
    "predicates": "predicate",
    "recipes": "recipe",
    "item_modifiers": "item_modifier",
    "structures": "structure",
    "tags/functions": "tags/function",
    "tags/blocks": "tags/block",
    "tags/items": "tags/item",
    "tags/entity_types": "tags/entity_type",
}


def check_json() -> None:
    for base in (DP, RP):
        for p in sorted(base.rglob("*.json")):
            try:
                json.loads(p.read_text(encoding="utf-8"))
            except Exception as e:
                errors.append(f"JSON 문법 오류: {p.relative_to(ROOT)}\n    {e}")


def check_folder_names() -> None:
    for p in DP.rglob("*"):
        if not p.is_dir():
            continue
        rel = p.relative_to(DP).as_posix()
        for bad, good in PLURAL_MISTAKES.items():
            if rel.endswith("/" + bad) or rel == bad:
                errors.append(
                    f"폴더 이름이 구버전 복수형이다: {rel}  →  {good} 로 바꿔라 (1.21+)"
                )


def collect_resources() -> dict[str, set[str]]:
    """데이터팩에 실제로 존재하는 리소스 목록을 수집한다."""
    kinds = {
        "function": ("function", ".mcfunction"),
        "loot_table": ("loot_table", ".json"),
        "predicate": ("predicate", ".json"),
        "item_modifier": ("item_modifier", ".json"),
        "advancement": ("advancement", ".json"),
        "recipe": ("recipe", ".json"),
        "tags/function": ("tags/function", ".json"),
        "tags/block": ("tags/block", ".json"),
        "tags/entity_type": ("tags/entity_type", ".json"),
        "dimension": ("dimension", ".json"),
        "worldgen/biome": ("worldgen/biome", ".json"),
    }
    found: dict[str, set[str]] = {k: set() for k in kinds}
    data_dir = DP / "data"
    if not data_dir.is_dir():
        errors.append("data/ 폴더가 없다")
        return found
    for ns_dir in data_dir.iterdir():
        if not ns_dir.is_dir():
            continue
        ns = ns_dir.name
        for key, (sub, ext) in kinds.items():
            base = ns_dir / sub
            if not base.is_dir():
                continue
            for p in base.rglob("*" + ext):
                name = p.relative_to(base).with_suffix("").as_posix()
                found[key].add(f"{ns}:{name}")
    return found


FUNC_CALL = re.compile(r"\bfunction\s+(#?)([a-z0-9_.-]+:[a-z0-9_./-]+)")
PRED_REF = re.compile(r"\bpredicate[= ]+([a-z0-9_.-]+:[a-z0-9_./-]+)")
LOOT_REF = re.compile(r'DeathLootTable:"([^"]+)"')
ITEMMOD_REF = re.compile(r"\bitem modify \S+ \S+ (?:\S+ )?([a-z0-9_.-]+:[a-z0-9_./-]+)")


def check_references(found: dict[str, set[str]]) -> None:
    for p in sorted(DP.rglob("*.mcfunction")):
        rel = p.relative_to(ROOT)
        text = p.read_text(encoding="utf-8")
        for i, raw in enumerate(text.splitlines(), 1):
            line = raw.strip()
            if not line or line.startswith("#"):
                continue

            if len(line) > LIMIT:
                errors.append(f"{rel}:{i} 명령 길이 {len(line)}자 > {LIMIT}자 한계")

            for is_tag, ref in FUNC_CALL.findall(line):
                pool = found["tags/function"] if is_tag else found["function"]
                if ref not in pool:
                    kind = "함수 태그" if is_tag else "함수"
                    errors.append(f"{rel}:{i} 존재하지 않는 {kind}: {'#' if is_tag else ''}{ref}")

            for ref in PRED_REF.findall(line):
                if ref not in found["predicate"]:
                    errors.append(f"{rel}:{i} 존재하지 않는 predicate: {ref}")

            for ref in LOOT_REF.findall(line):
                if ref not in found["loot_table"]:
                    errors.append(f"{rel}:{i} 존재하지 않는 loot_table: {ref}")

            for ref in ITEMMOD_REF.findall(line):
                if ref not in found["item_modifier"]:
                    warnings.append(f"{rel}:{i} item_modifier 를 못 찾음(오탐 가능): {ref}")

    # 함수 태그가 가리키는 함수도 검사
    for p in sorted((DP / "data").rglob("tags/function/*.json")):
        try:
            data = json.loads(p.read_text(encoding="utf-8"))
        except Exception:
            continue
        for v in data.get("values", []):
            ref = v["id"] if isinstance(v, dict) else v
            ref = ref.lstrip("#")
            if ref not in found["function"] and ref not in found["tags/function"]:
                errors.append(f"{p.relative_to(ROOT)} 가 없는 함수를 가리킨다: {ref}")


def check_common_mistakes() -> None:
    for p in sorted(DP.rglob("*.mcfunction")):
        rel = p.relative_to(ROOT)
        text = p.read_text(encoding="utf-8")

        # 통계 기반 우클릭 감지를 쓰면서 리셋이 없는 경우
        # (설명문·tellraw 안의 텍스트는 제외해야 오탐이 안 난다)
        code_lines = [
            ln for ln in text.splitlines()
            if ln.strip() and not ln.strip().startswith("#")
            and "tellraw" not in ln and "give " not in ln and "title " not in ln
        ]
        code = "\n".join(code_lines)
        uses_stat_score = re.search(r"(scores=\{[^}]*study\.use\.|@s\s+study\.use\.)", code)
        if uses_stat_score and "scoreboard players set" not in code:
            warnings.append(f"{rel} used 통계 점수를 읽는데 리셋 코드가 없다 (매 틱 발동 위험)")

        for i, raw in enumerate(text.splitlines(), 1):
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            # execute as @e[...] run <위치가 필요한 명령>  → at @s 누락 의심
            if re.search(r"\bas\s+@[aenprs]\[", line) and " at " not in line:
                if re.search(r"\brun\s+(particle|playsound|summon|setblock|fill|tp\s+@s\s+[~^])", line):
                    warnings.append(
                        f"{rel}:{i} as 만 있고 at 이 없다. 위치가 안 바뀐다 → 'at @s' 필요할 수 있음"
                    )
            # 매크로 줄이 아닌데 $( 를 쓴 경우
            if "$(" in line and not raw.startswith("$"):
                errors.append(f"{rel}:{i} $( 를 쓰면서 줄 앞에 $ 가 없다 (매크로가 동작하지 않는다)")


def check_pack_mcmeta() -> None:
    for base, label in ((DP, "데이터팩"), (RP, "리소스팩")):
        mm = base / "pack.mcmeta"
        if not mm.is_file():
            errors.append(f"{label}에 pack.mcmeta 가 없다: {mm.relative_to(ROOT)}")
            continue
        try:
            data = json.loads(mm.read_text(encoding="utf-8"))
        except Exception as e:
            errors.append(f"{label} pack.mcmeta JSON 오류: {e}")
            continue
        if "pack" not in data or "pack_format" not in data.get("pack", {}):
            errors.append(f"{label} pack.mcmeta 에 pack.pack_format 이 없다")


def main() -> None:
    check_json()
    check_pack_mcmeta()
    check_folder_names()
    found = collect_resources()
    check_references(found)
    check_common_mistakes()

    n_func = len(found["function"])
    n_json = len(list(DP.rglob("*.json"))) + len(list(RP.rglob("*.json")))
    print(f"검사 대상: 함수 {n_func}개, JSON {n_json}개")

    if warnings:
        print(f"\n경고 {len(warnings)}건")
        for w in warnings:
            print(f"  ⚠ {w}")

    if errors:
        print(f"\n오류 {len(errors)}건")
        for e in errors:
            print(f"  ✖ {e}")
        sys.exit(1)

    print("\n✔ 오류 없음. 게임에 넣어도 된다.")


if __name__ == "__main__":
    main()
