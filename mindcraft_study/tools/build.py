#!/usr/bin/env python3
"""
build.py — 데이터팩과 리소스팩을 .zip 으로 묶는다.

마인크래프트는 폴더 그대로도 읽지만, 배포할 때는 zip 이 편하다.
★ 중요: zip 안에 폴더가 한 겹 더 들어가면 인식하지 않는다.
   pack.mcmeta 가 zip 최상단에 있어야 한다. 이 스크립트는 그렇게 만든다.

사용법:
  python3 tools/build.py                # dist/ 에 zip 생성
  python3 tools/build.py --install      # 아래 경로 자동 탐색해서 설치까지
  python3 tools/build.py --world "내 월드"   # 특정 월드의 datapacks 로 복사

설치 위치
  데이터팩 : <월드 폴더>/datapacks/
  리소스팩 : <.minecraft>/resourcepacks/
"""
import argparse
import os
import shutil
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"

TARGETS = [
    ("datapack/study_room", "study_room_datapack.zip"),
    ("resourcepack/study_room", "study_room_resourcepack.zip"),
]

# 리소스팩·데이터팩에 들어가면 안 되는 쓰레기 파일
EXCLUDE_NAMES = {".DS_Store", "Thumbs.db", "desktop.ini"}
EXCLUDE_SUFFIX = {".md", ".py", ".bak", ".orig"}


def guess_minecraft_dir() -> Path | None:
    """OS 별 .minecraft 위치를 추측한다."""
    home = Path.home()
    candidates = [
        home / "AppData/Roaming/.minecraft",            # Windows
        home / "Library/Application Support/minecraft",  # macOS
        home / ".minecraft",                             # Linux
    ]
    for c in candidates:
        if c.is_dir():
            return c
    return None


def make_zip(src: Path, out: Path) -> int:
    if not (src / "pack.mcmeta").is_file():
        print(f"  ✖ {src} 에 pack.mcmeta 가 없다. 건너뜀")
        return 0

    out.parent.mkdir(parents=True, exist_ok=True)
    if out.exists():
        out.unlink()

    count = 0
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for path in sorted(src.rglob("*")):
            if path.is_dir():
                continue
            if path.name in EXCLUDE_NAMES:
                continue
            if path.suffix.lower() in EXCLUDE_SUFFIX:
                continue
            # arcname = src 기준 상대 경로 → pack.mcmeta 가 최상단에 온다
            z.write(path, path.relative_to(src).as_posix())
            count += 1
    size_kb = out.stat().st_size / 1024
    print(f"  ✔ {out.name}  ({count}개 파일, {size_kb:.1f} KB)")
    return count


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--install", action="store_true", help=".minecraft 를 찾아 리소스팩 설치")
    ap.add_argument("--world", help="데이터팩을 넣을 월드 이름 또는 경로")
    args = ap.parse_args()

    print("빌드 중...")
    total = 0
    for rel, zipname in TARGETS:
        total += make_zip(ROOT / rel, DIST / zipname)
    if total == 0:
        sys.exit("빌드할 것이 없다.")

    mc = guess_minecraft_dir()

    if args.install:
        if not mc:
            print("  ! .minecraft 를 찾지 못했다. 수동으로 복사해라.")
        else:
            dest = mc / "resourcepacks"
            dest.mkdir(parents=True, exist_ok=True)
            shutil.copy2(DIST / "study_room_resourcepack.zip", dest)
            print(f"  ✔ 리소스팩 설치: {dest}")

    if args.world:
        wp = Path(args.world)
        if not wp.is_dir() and mc:
            wp = mc / "saves" / args.world
        if not wp.is_dir():
            print(f"  ! 월드 폴더를 찾지 못했다: {args.world}")
        else:
            dest = wp / "datapacks"
            dest.mkdir(parents=True, exist_ok=True)
            shutil.copy2(DIST / "study_room_datapack.zip", dest)
            print(f"  ✔ 데이터팩 설치: {dest}")
            print("    게임에서 /reload 를 실행해라.")

    print("\n수동 설치 안내")
    print(f"  데이터팩 → <월드폴더>/datapacks/  에 {DIST.name}/study_room_datapack.zip 복사 후 /reload")
    print(f"  리소스팩 → <.minecraft>/resourcepacks/  에 복사 후 설정에서 활성화")
    if mc:
        print(f"  (감지된 .minecraft: {mc})")


if __name__ == "__main__":
    main()
