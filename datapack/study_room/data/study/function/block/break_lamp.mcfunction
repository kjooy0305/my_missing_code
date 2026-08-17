# study:block/break_lamp
# 가장 가까운 램프를 제거하고 설치기 아이템을 돌려준다.
# 사용: /function study:block/break_lamp  (플레이어로서 실행)
execute unless entity @e[type=item_display,tag=study.lamp,distance=..5] run return run title @s actionbar [{"text":"근처에 램프가 없다","color":"red"}]

# 램프 위치의 light 블록도 함께 제거해야 한다 (안 하면 유령 조명이 남는다)
execute at @e[type=item_display,tag=study.lamp,distance=..5,limit=1,sort=nearest] run setblock ~ ~ ~ minecraft:air replace minecraft:light
execute at @e[type=item_display,tag=study.lamp,distance=..5,limit=1,sort=nearest] run particle minecraft:block minecraft:sea_lantern ~ ~ ~ 0.3 0.3 0.3 1 30 normal @a
kill @e[type=item_display,tag=study.lamp,distance=..5,limit=1,sort=nearest]
playsound minecraft:block.glass.break block @a ~ ~ ~ 1 1
title @s actionbar [{"text":"램프 회수","color":"yellow"}]
