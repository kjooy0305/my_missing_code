# study:rpg/spend_int — 지능 (최대 마나 + 마나 재생)
execute unless score @s study.points matches 1.. run return run title @s actionbar [{"text":"스탯 포인트가 없다","color":"red"}]
scoreboard players remove @s study.points 1
scoreboard players add @s study.int 1
scoreboard players add @s study.manamax 5
title @s actionbar [{"text":"지능 +1  → ","color":"aqua"},{"score":{"name":"@s","objective":"study.int"},"color":"white"}]
playsound minecraft:block.anvil_land player @s ~ ~ ~ 0.4 1.8
