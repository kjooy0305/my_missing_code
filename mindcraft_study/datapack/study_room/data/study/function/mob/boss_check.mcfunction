# study:mob/boss_check
# 보스 사망 감지. tick_slow(1초마다)에서 호출.
#
# ★ "몹이 죽었다"를 감지하는 3가지 방법
#   1) 이 파일처럼 "전투 중 상태인데 엔티티가 없다" → 가장 간단하고 확실
#   2) advancement 의 player_killed_entity 트리거 → 누가 죽였는지까지 알 수 있다
#   3) loot_table 로는 드롭만 처리할 수 있고 함수 호출은 못 한다
#
# #boss_phase 가 1 이상 = 전투 중이라는 뜻. (소환 시 1로 설정, 사망 시 0으로)

execute if score #boss_phase study.phase matches 1.. unless entity @e[tag=study.boss] run function study:mob/boss_death
