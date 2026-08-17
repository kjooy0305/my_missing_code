# study:util/raycast/start
# ══════════════════════════════════════════════════════════
# 레이캐스트 = "바라보는 방향으로 가상의 선을 뻗어 처음 부딪힌 것을 찾는다"
# 마인크래프트 데이터팩의 가장 중요한 기술 하나. 지팡이·총·조준·순간이동의 기반.
#
# 원리: ^ ^ ^0.4  ← 캐럿 좌표(local coords). "내가 바라보는 방향으로 0.4칸 전진"
#      이걸 재귀 함수로 반복하며 매 지점에서 충돌을 검사한다.
#
# 사용법:
#   scoreboard players set #ray_mode study.tmp 1      ← 무엇을 할지 번호로 지정
#   execute as <플레이어> at @s run function study:util/raycast/start
# ══════════════════════════════════════════════════════════

# 상태 초기화 (전역 가짜 플레이어 점수를 변수처럼 쓴다)
scoreboard players set #ray_dist study.tmp 0
scoreboard players set #ray_done study.tmp 0

# anchored eyes = 발밑이 아니라 "눈높이"에서 시작. 이걸 빼먹으면 조준이 아래로 쏠린다.
execute anchored eyes positioned ^ ^ ^ run function study:util/raycast/step
