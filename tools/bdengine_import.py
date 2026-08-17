#!/usr/bin/env python3
"""
bdengine_import.py — BDEngine 결과물을 데이터팩 함수로 변환한다.

═══════════════════════════════════════════════════════════════
왜 필요한가?
  BDEngine(block.bdengine.app)에서 [Export] → [Command] 를 누르면
  아주 긴 /summon 명령 한 줄이 나온다. 이걸 그냥 커맨드 블록에 넣으면
    · 32500자 제한을 넘겨 잘린다
    · 태그가 없어서 나중에 지울 수 없다 (모델 조각이 월드에 영구 잔류!)
    · 부모를 kill 해도 Passengers(자식)는 살아남는다
  이 스크립트가 그 세 문제를 전부 해결한다.
═══════════════════════════════════════════════════════════════

사용법
  # 1) BDEngine 의 Command 출력을 파일로 저장했을 때
  python3 tools/bdengine_import.py my_model.txt --name dragon

  # 2) 클립보드 내용을 직접 붙여넣을 때 (엔터 두 번으로 입력 종료)
  python3 tools/bdengine_import.py --stdin --name dragon

  # 3) 위치 오프셋을 주고 싶을 때
  python3 tools/bdengine_import.py my_model.txt --name dragon --offset "~ ~1 ~"

생성물
  datapack/study_room/data/study/function/display/models/<name>.mcfunction        소환
  datapack/study_room/data/study/function/display/models/<name>_remove.mcfunction 제거

게임에서
  /function study:display/models/<name>
  /function study:display/models/<name>_remove
"""
import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "datapack/study_room/data/study/function/display/models"

MC_COMMAND_LIMIT = 32500


# ─────────────────────────────────────────────────────────────
# SNBT 스캐너 — 문자열/이스케이프를 인식하며 괄호 깊이를 센다
# ─────────────────────────────────────────────────────────────
def find_matching(s: str, start: int) -> int:
    """s[start] 가 { 또는 [ 일 때, 짝이 맞는 닫는 괄호의 인덱스를 반환."""
    open_ch = s[start]
    close_ch = {"{": "}", "[": "]"}[open_ch]
    depth = 0
    i = start
    in_str = False
    quote = ""
    while i < len(s):
        c = s[i]
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == quote:
                in_str = False
        else:
            if c in "\"'":
                in_str = True
                quote = c
            elif c in "{[":
                depth += 1
            elif c in "}]":
                depth -= 1
                if depth == 0:
                    return i
        i += 1
    raise ValueError("괄호가 닫히지 않았다. BDEngine 출력이 잘렸을 수 있다.")


def split_top_level(s: str) -> list[tuple[int, int]]:
    """배열 내부 문자열에서 최상위 요소들의 (시작, 끝) 구간 목록을 반환."""
    spans = []
    depth = 0
    in_str = False
    quote = ""
    start = 0
    i = 0
    while i < len(s):
        c = s[i]
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == quote:
                in_str = False
        else:
            if c in "\"'":
                in_str = True
                quote = c
            elif c in "{[":
                depth += 1
            elif c in "}]":
                depth -= 1
            elif c == "," and depth == 0:
                spans.append((start, i))
                start = i + 1
        i += 1
    if s[start:].strip():
        spans.append((start, len(s)))
    return spans


def find_key_at_depth1(body: str, key: str) -> int | None:
    """compound 내용(중괄호 제외) 안에서 최상위 key 의 위치를 찾는다."""
    depth = 0
    in_str = False
    quote = ""
    i = 0
    pat = key
    while i < len(body):
        c = body[i]
        if in_str:
            if c == "\\":
                i += 2
                continue
            if c == quote:
                in_str = False
        else:
            if c in "\"'":
                in_str = True
                quote = c
            elif c in "{[":
                depth += 1
            elif c in "}]":
                depth -= 1
            elif depth == 0 and body.startswith(pat, i):
                before_ok = i == 0 or body[i - 1] in "{,"
                after = body[i + len(pat):].lstrip()
                if before_ok and after.startswith(":"):
                    return i
        i += 1
    return None


def inject_tags(compound: str, tags: list[str], depth: int = 0) -> str:
    """
    compound(={...} 문자열)의 최상위에 Tags 를 넣거나 기존 Tags 에 합친다.
    Passengers 안의 자식 compound 에도 재귀적으로 같은 처리를 한다.
    """
    assert compound.startswith("{"), "compound 는 { 로 시작해야 한다"
    end = find_matching(compound, 0)
    body = compound[1:end]
    tail = compound[end + 1:]

    tag_snbt = ",".join(f'"{t}"' for t in tags)

    # ── 1) Passengers 재귀 처리 (먼저 해야 인덱스가 안 밀린다) ──
    pi = find_key_at_depth1(body, "Passengers")
    if pi is not None:
        colon = body.index(":", pi + len("Passengers"))
        arr_open = body.index("[", colon)
        arr_close = find_matching(body, arr_open)
        inner = body[arr_open + 1:arr_close]
        new_children = []
        for a, b in split_top_level(inner):
            child = inner[a:b].strip()
            if child.startswith("{"):
                child = inject_tags(child, tags, depth + 1)
            new_children.append(child)
        body = body[:arr_open + 1] + ",".join(new_children) + body[arr_close:]

    # ── 2) 자기 자신의 Tags 처리 ──
    ti = find_key_at_depth1(body, "Tags")
    if ti is not None:
        colon = body.index(":", ti + len("Tags"))
        arr_open = body.index("[", colon)
        existing = body[arr_open + 1:find_matching(body, arr_open)].strip()
        merged = tag_snbt + ("," + existing if existing else "")
        arr_close = find_matching(body, arr_open)
        body = body[:arr_open + 1] + merged + body[arr_close:]
    else:
        sep = "," if body.strip() else ""
        body = f"Tags:[{tag_snbt}]{sep}" + body

    return "{" + body + "}" + tail


# ─────────────────────────────────────────────────────────────
def parse_summon(cmd: str) -> tuple[str, str, str]:
    """'/summon <entity> <x y z> {nbt}' → (엔티티, 좌표, nbt)"""
    cmd = cmd.strip()
    if cmd.startswith("/"):
        cmd = cmd[1:]
    if not cmd.startswith("summon"):
        raise SystemExit(
            "summon 명령이 아니다. BDEngine 의 [Export] → [Command] 결과를 넣어라.\n"
            f"받은 내용의 앞부분: {cmd[:80]}"
        )

    brace = cmd.find("{")
    if brace == -1:
        raise SystemExit("NBT({...}) 가 없다. 출력이 잘렸을 수 있다.")

    head = cmd[:brace].split()
    # head = ['summon', '<entity>', 'x', 'y', 'z']  (좌표가 생략된 형태도 있다)
    entity = head[1] if len(head) > 1 else "block_display"
    coords = " ".join(head[2:5]) if len(head) >= 5 else "~ ~ ~"

    nbt = cmd[brace:]
    return entity, coords, nbt


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("file", nargs="?", help="BDEngine Command 출력이 담긴 텍스트 파일")
    ap.add_argument("--stdin", action="store_true", help="표준입력으로 붙여넣기")
    ap.add_argument("--name", required=True, help="모델 이름 (함수 파일명 / 태그에 사용)")
    ap.add_argument("--offset", default=None, help='소환 좌표 (기본: 원본 유지, 예: "~ ~1 ~")')
    ap.add_argument("--namespace", default="study", help="데이터팩 네임스페이스 (기본 study)")
    args = ap.parse_args()

    if args.stdin or not args.file:
        print("BDEngine 의 /summon 명령을 붙여넣고 Ctrl+D (Windows: Ctrl+Z, Enter) 를 눌러라:")
        raw = sys.stdin.read()
    else:
        raw = Path(args.file).read_text(encoding="utf-8")

    raw = raw.strip()
    if not raw:
        raise SystemExit("입력이 비어 있다.")

    name = re.sub(r"[^0-9a-z_]", "_", args.name.lower())
    ns = args.namespace

    entity, coords, nbt = parse_summon(raw)
    if args.offset:
        coords = args.offset

    tags = ["study.entity", "study.model", f"study.model.{name}"]
    nbt_tagged = inject_tags(nbt, tags)

    summon_cmd = f"summon {entity} {coords} {nbt_tagged}"

    # ── 길이 검사 ──
    length = len(summon_cmd)
    warn = ""
    if length > MC_COMMAND_LIMIT:
        warn = (
            f"# ⚠ 경고: 이 명령은 {length}자로 한계({MC_COMMAND_LIMIT}자)를 넘는다.\n"
            "#   커맨드 블록에는 넣을 수 없다. 데이터팩 함수로는 실행되지만,\n"
            "#   더 안전하게 하려면 BDEngine 에서 [Export] → [Datapack] 을 쓰거나\n"
            "#   모델을 여러 부분으로 나눠 각각 소환한 뒤 ride 로 합쳐라.\n"
        )

    OUT_DIR.mkdir(parents=True, exist_ok=True)

    spawn_path = OUT_DIR / f"{name}.mcfunction"
    spawn_path.write_text(
        f"# {ns}:display/models/{name}\n"
        f"# BDEngine 에서 가져온 모델. bdengine_import.py 가 자동 생성했다.\n"
        f"# 붙은 태그: {', '.join(tags)}  (자식 Passengers 전체에 동일 적용)\n"
        f"# 소환:  /function {ns}:display/models/{name}\n"
        f"# 제거:  /function {ns}:display/models/{name}_remove\n"
        f"#\n"
        f"# 엔티티: {entity} / 좌표: {coords} / 명령 길이: {length}자\n"
        f"{warn}"
        f"\n{summon_cmd}\n",
        encoding="utf-8",
    )

    remove_path = OUT_DIR / f"{name}_remove.mcfunction"
    remove_path.write_text(
        f"# {ns}:display/models/{name}_remove\n"
        f"# 이 모델의 모든 조각을 제거한다.\n"
        f"# ★ 부모만 kill 하면 Passengers(자식)가 월드에 남는다. 태그로 전부 지워야 한다.\n"
        f"kill @e[tag=study.model.{name}]\n",
        encoding="utf-8",
    )

    print(f"✔ 생성: {spawn_path.relative_to(ROOT)}")
    print(f"✔ 생성: {remove_path.relative_to(ROOT)}")
    print(f"  명령 길이 {length}자", "← 한계 초과!" if length > MC_COMMAND_LIMIT else "(정상)")
    print(f"\n게임에서:")
    print(f"  /reload")
    print(f"  /function {ns}:display/models/{name}")
    print(f"  /function {ns}:display/models/{name}_remove")


if __name__ == "__main__":
    main()
