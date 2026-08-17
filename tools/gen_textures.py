#!/usr/bin/env python3
"""
gen_textures.py — 리소스팩용 16x16 아이템 텍스처를 생성한다.

왜 이런 스크립트가 있나?
  커스텀 아이템의 외형을 바꾸려면 PNG 텍스처가 필요하다. 그림판으로 그려도 되지만,
  여기서는 "코드로 정의한 도트"를 PNG로 뽑아 버전 관리가 되게 했다.
  픽셀을 문자로 그리므로 수정도 쉽다.

사용법:
  python3 tools/gen_textures.py
  → resourcepack/study_room/assets/study/textures/item/*.png 생성

직접 그린 PNG로 교체하려면 같은 이름으로 덮어쓰면 된다. (16x16 권장, PNG-32)
"""
from pathlib import Path

try:
    from PIL import Image
except ImportError:
    raise SystemExit("Pillow 가 필요하다:  pip install pillow")

OUT = Path(__file__).resolve().parent.parent / \
    "resourcepack/study_room/assets/study/textures/item"

# 색 팔레트 — 문자 하나 = 색 하나. '.' 은 투명.
PALETTE = {
    '.': (0, 0, 0, 0),
    # 나무 손잡이
    'w': (94, 62, 34, 255),
    'W': (128, 86, 48, 255),
    'd': (61, 40, 22, 255),
    # 청록 수정 (지팡이)
    'c': (86, 227, 227, 255),
    'C': (170, 250, 250, 255),
    'e': (36, 140, 156, 255),
    # 금색 테두리
    'g': (222, 175, 60, 255),
    'G': (255, 224, 130, 255),
    # 어두운 금속 (영혼검)
    'k': (38, 36, 48, 255),
    'K': (66, 64, 84, 255),
    'l': (110, 110, 134, 255),
    # 붉은 영혼빛
    'r': (176, 40, 52, 255),
    'R': (232, 78, 92, 255),
    # 램프 유리
    'b': (150, 236, 255, 255),
    'B': (226, 252, 255, 255),
    # 회색 금속
    's': (92, 96, 104, 255),
    'S': (140, 146, 156, 255),
}

# ── 번개 지팡이 ────────────────────────────────────────────
MAGIC_WAND = """
..........eCe...
.........eCCCe..
.........cCCCc..
..........cCc...
.......gg.c.....
......gGg.......
.....gWg........
....dWg.........
....Wd..........
...dW...........
...Wd...........
..dW............
..Wd............
.dW.............
.Wd.............
.d..............
"""

# ── 영혼검 ────────────────────────────────────────────────
SOUL_SWORD = """
.............kK.
............kKl.
...........kKl..
..........kKl...
.........kKl....
........kKl.....
.......kKl......
......kKl.......
.....kKl........
..g.kKl.........
.gRg Kl.........
g.gRgl..........
..gRRg..........
.dW.gg..........
dWd.............
Wd..............
"""

# ── 마법 램프 ─────────────────────────────────────────────
STUDY_LAMP = """
.......gg.......
.......Gg.......
......sSSs......
.....sBbbBs.....
....sBbCCbBs....
....sbCBBCbs....
....sbCBBCbs....
....sBbCCbBs....
.....sBbbBs.....
......sSSs......
......gGGg......
.....g.gg.g.....
......gGGg......
.......gg.......
................
................
"""

# ── 감시자의 눈 (보스 아이콘 / GUI 용) ────────────────────────
WATCHER_EYE = """
................
....kkkkkkkk....
..kkKKKKKKKKkk..
.kKKlllllllKKKk.
kKKlRRRRRRRlKKKk
kKlRRrrrrrRRlKKk
kKlRrrkkkrrRlKKk
kKlRrkkkkkrRlKKk
kKlRrkkkkkrRlKKk
kKlRrrkkkrrRlKKk
kKlRRrrrrrRRlKKk
.kKlRRRRRRRlKKk.
.kKKlllllllKKk..
..kkKKKKKKKKk...
....kkkkkkkk....
................
"""


def build(name: str, art: str) -> None:
    rows = [r for r in art.strip("\n").split("\n")]
    # 16x16 로 정규화 (짧은 줄은 투명으로 채움)
    rows = [(r + "." * 16)[:16] for r in rows]
    rows = (rows + ["." * 16] * 16)[:16]

    img = Image.new("RGBA", (16, 16), (0, 0, 0, 0))
    px = img.load()
    for y, row in enumerate(rows):
        for x, ch in enumerate(row):
            px[x, y] = PALETTE.get(ch, (0, 0, 0, 0))

    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / f"{name}.png"
    img.save(path)
    print(f"  생성: {path.relative_to(OUT.parents[5])}")


if __name__ == "__main__":
    print("텍스처 생성 중...")
    build("magic_wand", MAGIC_WAND)
    build("soul_sword", SOUL_SWORD)
    build("study_lamp", STUDY_LAMP)
    build("watcher_eye", WATCHER_EYE)
    print("완료. 리소스팩을 다시 불러오려면 게임에서 F3+T 를 눌러라.")
