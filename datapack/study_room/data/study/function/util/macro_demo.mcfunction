# study:util/macro_demo
# ══════════════════════════════════════════════════════════
# 매크로 실전 예제 모음 — 1.20.2+ 데이터팩의 최대 무기
#
# 문제: 명령어에 "변수"를 넣을 수 없었다.
#   /tp @s ~ <점수> ~   ← 이런 걸 못 했다
# 해결: 매크로. $(변수) 를 쓰고 줄 앞에 $ 를 붙인다.
#
# 값을 넘기는 3가지 방법
#   1) 직접:      function ns:f {name:"값", amount:5}
#   2) 스토리지:  function ns:f with storage ns:tmp
#   3) 엔티티NBT: function ns:f with entity @s
# ══════════════════════════════════════════════════════════

# ── 예제 1: 점수를 명령어에 꽂아 넣기 ────────────────────────
# 점수 → 스토리지 → 매크로 순서가 정석이다.
scoreboard players set #demo study.tmp 25
execute store result storage study:tmp value int 1 run scoreboard players get #demo study.tmp
function study:util/macro_say with storage study:tmp

# ── 예제 2: 좌표를 변수로 ──────────────────────────────────
execute store result storage study:tmp x int 1 run data get entity @s Pos[0] 1
execute store result storage study:tmp y int 1 run data get entity @s Pos[1] 1
execute store result storage study:tmp z int 1 run data get entity @s Pos[2] 1
function study:util/macro_mark with storage study:tmp

# ── 예제 3: 아이템 이름을 변수로 (직접 전달) ──────────────────
function study:util/macro_give {item:"minecraft:diamond",amount:3}

tellraw @s [{"text":"[매크로] ","color":"light_purple"},{"text":"3가지 예제를 실행했다. 파일을 열어 코드를 보라.","color":"white"}]
