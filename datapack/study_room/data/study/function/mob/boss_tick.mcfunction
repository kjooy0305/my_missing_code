# study:mob/boss_tick
# 매 틱 실행. @s = 보스 본체, 실행 위치 = 보스 위치.
# ══════════════════════════════════════════════════════════
# 이게 MythicMobs 의 Skills 목록에 해당한다.
#   MythicMobs:  - skill{s=Slam} @Self ~onTimer:100
#   데이터팩:     타이머 점수를 세다가 특정 값에서 스킬 함수 호출
# ══════════════════════════════════════════════════════════

# ── 체력을 점수로 가져와 보스바에 반영 ──────────────────────
# execute store result score ... run data get ... 이 "NBT → 점수" 변환의 표준 방법.
execute store result score #boss_hp study.hp run data get entity @s Health 1
bossbar set study:boss value #boss_hp
execute store result bossbar study:boss value run scoreboard players get #boss_hp study.hp

# ── 페이즈 전환 (체력 비율에 따라) ──────────────────────────
# 400 → 60% 이하(240)에서 2페이즈, 30% 이하(120)에서 3페이즈
execute if score #boss_hp study.hp matches ..240 if score #boss_phase study.phase matches 1 run function study:mob/phase_2
execute if score #boss_hp study.hp matches ..120 if score #boss_phase study.phase matches 2 run function study:mob/phase_3

# ── 스킬 타이머 ───────────────────────────────────────────
scoreboard players add #boss_timer study.timer 1

# 1페이즈: 5초마다 강타
execute if score #boss_phase study.phase matches 1 if score #boss_timer study.timer matches 100.. run function study:mob/skill/slam
# 2페이즈: 4초마다 강타 + 8초마다 하수인 소환
execute if score #boss_phase study.phase matches 2 if score #boss_timer study.timer matches 80.. run function study:mob/skill/slam
execute if score #boss_phase study.phase matches 2 if score #boss_timer study.timer matches 160.. run function study:mob/skill/summon_minions
# 3페이즈: 3초마다 강타 + 화염 탄막
execute if score #boss_phase study.phase matches 3 if score #boss_timer study.timer matches 60.. run function study:mob/skill/volley
execute if score #boss_phase study.phase matches 3 if score #boss_timer study.timer matches 120.. run function study:mob/skill/slam

# 타이머 리셋
execute if score #boss_timer study.timer matches 200.. run scoreboard players set #boss_timer study.timer 0

# ── 지속 연출 (페이즈별로 파티클이 달라진다) ──────────────────
execute if score #boss_phase study.phase matches 1 run particle minecraft:soul ~ ~0.2 ~ 0.5 0.1 0.5 0.01 2 normal @a
execute if score #boss_phase study.phase matches 2 run particle minecraft:soul_fire_flame ~ ~0.2 ~ 0.6 0.1 0.6 0.01 3 normal @a
execute if score #boss_phase study.phase matches 3 run particle minecraft:flame ~ ~0.2 ~ 0.7 0.2 0.7 0.02 5 normal @a

# ── 이탈 방지 (아레나 밖으로 나가면 되돌린다) ─────────────────
# 보스가 도망가거나 낙사하는 걸 막는 실전 처리
execute unless predicate study:in_study_room run tp @s @p

# ── 어그로 유지: 가장 가까운 플레이어를 타겟으로 강제 지정 ──────
execute if score #boss_timer study.timer matches 40 run data modify entity @s AngryAt set from entity @p UUID
