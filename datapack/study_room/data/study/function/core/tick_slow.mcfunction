# study:core/tick_slow
# 1초(20틱)에 1번만 실행되는 무거운 처리들.

# 신규 플레이어 초기화: level 점수가 없는 플레이어를 찾아 초기화
execute as @a unless score @s study.level matches -2147483648.. run function study:rpg/init_player

# 마나 재생 (최대치 미만인 플레이어만)
execute as @a run function study:rpg/mana_regen

# NPC 동작 (플레이어 바라보기 등)
execute as @e[type=text_display,tag=study.npc] at @s run function study:display/npc_tick

# 보스 사망 감지
function study:mob/boss_check

# 스터디룸 안에 있는지 판정 → 태그로 표시
# predicate 를 써서 영역 판정을 재사용한다.
tag @a remove study.in_room
execute as @a if predicate study:in_study_room run tag @s add study.in_room

# 방 안에 있으면 야간 투시(조명) 부여 — 학습 편의
effect give @a[tag=study.in_room] night_vision 15 0 true
