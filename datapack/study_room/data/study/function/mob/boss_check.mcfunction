# study:mob/boss_check
# 보스 사망 감지 + 정리. tick_slow(1초마다)에서 호출.
#
# ★ "몹이 죽었다"를 감지하는 방법 3가지
#   1) 이 파일처럼 "보스바가 켜져 있는데 엔티티가 없다" → 가장 간단하고 확실
#   2) advancement 의 minecraft:player_killed_entity 트리거 → 누가 죽였는지까지 알 수 있다
#   3) DeathLootTable 안에 function 을 넣는 방법은 없다. 대신 loot_table 로 드롭만 처리한다

# 보스바가 켜져 있는데 보스 엔티티가 없으면 = 죽었다
execute if data storage study:config {} unless entity @e[tag=study.boss] if entity @a run function study:mob/boss_death_check
