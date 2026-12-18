# study:rpg/spend_dex — 민첩 (이동속도로 반영)
execute unless score @s study.points matches 1.. run return run title @s actionbar [{"text":"스탯 포인트가 없다","color":"red"}]
scoreboard players remove @s study.points 1
scoreboard players add @s study.dex 1
# 민첩 → 이동속도. 기본 0.1, 민첩 1당 +0.002 (스토리지 double 로 계산)
scoreboard players operation #v study.tmp = @s study.dex
execute store result storage study:tmp speed double 0.002 run scoreboard players get #v study.tmp
function study:rpg/apply_speed with storage study:tmp
title @s actionbar [{"text":"민첩 +1  → ","color":"green"},{"score":{"name":"@s","objective":"study.dex"},"color":"white"}]
playsound minecraft:block.anvil_land player @s ~ ~ ~ 0.4 1.8
