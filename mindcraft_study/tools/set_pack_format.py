#!/usr/bin/env python3
"""
set_pack_format.py — pack.mcmeta 의 pack_format 을 한 번에 바꾼다.

왜 필요한가?
  버전이 오를 때마다 pack_format 숫자가 바뀐다. 숫자가 안 맞으면
  게임이 "이 팩은 다른 버전용입니다" 경고를 띄운다.
  (supported_formats 범위 안에 들면 경고 없이 정상 로드된다)

내 버전의 pack_format 을 확인하는 가장 확실한 방법 3가지
  ① 게임에서 아무 리소스팩을 만들고 pack_format 을 999 로 넣어 보면
     "이 팩은 새 버전용입니다"라고만 나오고 실제 숫자는 안 알려준다 → 비추천
  ② .minecraft/versions/<버전>/<버전>.jar 를 압축 프로그램으로 열고
     version.json 을 보면 "pack_version": {"resource": N, "data": M} 이 있다  ← 가장 정확
  ③ 바닐라 데이터팩을 뽑아 보면 그 안의 pack.mcmeta 에 숫자가 들어있다

사용법
  python3 tools/set_pack_format.py --data 61 --resource 46
  python3 tools/set_pack_format.py --from-jar "~/.minecraft/versions/26.2/26.2.jar"
"""
import argparse
import json
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_MCMETA = ROOT / "datapack/study_room/pack.mcmeta"
RES_MCMETA = ROOT / "resourcepack/study_room/pack.mcmeta"


def read_from_jar(jar: Path) -> tuple[int, int]:
    """<버전>.jar 안의 version.json 에서 pack_version 을 읽는다."""
    with zipfile.ZipFile(jar) as z:
        with z.open("version.json") as f:
            info = json.load(f)
    pv = info.get("pack_version", {})
    if isinstance(pv, int):          # 아주 옛날 형식
        return pv, pv
    return int(pv["data"]), int(pv["resource"])


def patch(path: Path, fmt: int, label: str) -> None:
    if not path.is_file():
        print(f"  ! 없음: {path}")
        return
    data = json.loads(path.read_text(encoding="utf-8"))
    old = data["pack"].get("pack_format")
    data["pack"]["pack_format"] = fmt
    # supported_formats 범위도 이 숫자를 포함하게 넓혀 둔다
    sf = data["pack"].get("supported_formats")
    if isinstance(sf, dict):
        sf["min_inclusive"] = min(sf.get("min_inclusive", fmt), fmt)
        sf["max_inclusive"] = max(sf.get("max_inclusive", fmt), fmt, 9999)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"  ✔ {label}: pack_format {old} → {fmt}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", type=int, help="데이터팩 pack_format")
    ap.add_argument("--resource", type=int, help="리소스팩 pack_format")
    ap.add_argument("--from-jar", help="마인크래프트 <버전>.jar 에서 자동으로 읽기")
    args = ap.parse_args()

    d, r = args.data, args.resource

    if args.from_jar:
        jar = Path(args.from_jar).expanduser()
        if not jar.is_file():
            raise SystemExit(f"jar 파일을 찾을 수 없다: {jar}")
        d, r = read_from_jar(jar)
        print(f"{jar.name} 에서 읽음 → data={d}, resource={r}")

    if d is None and r is None:
        raise SystemExit("--data / --resource 또는 --from-jar 중 하나는 필요하다.")

    if d is not None:
        patch(DATA_MCMETA, d, "데이터팩")
    if r is not None:
        patch(RES_MCMETA, r, "리소스팩")


if __name__ == "__main__":
    main()
