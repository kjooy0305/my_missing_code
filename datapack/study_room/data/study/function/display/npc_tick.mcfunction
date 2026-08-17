# study:display/npc_tick
# NPC 유지 처리. @s = 이름표(text_display).
# 1초에 1번만 돌아간다 (tick_slow 에서 호출).

# 근처 플레이어가 없으면 아무것도 하지 않는다 (성능)
execute unless entity @a[distance=..16] run return 0

# 상호작용 감지: interaction 엔티티의 interaction 태그를 읽는다.
# 클릭이 발생하면 {interaction:{player:[I;...],timestamp:...}} 가 생긴다.
execute at @s as @e[type=interaction,tag=study.npc_hit,distance=..3,limit=1] if data entity @s interaction run function study:display/npc_talk
