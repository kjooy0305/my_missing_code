# study:rpg/spend_str — 스탯 포인트로 힘 올리기
execute unless score @s study.points matches 1.. run return run title @s actionbar [{"text":"스탯 포인트가 없다","color":"red"}]
scoreboard players remove @s study.points 1
scoreboard players add @s study.str 1
# 힘 → 공격력 반영: 공격력 = str / 3
scoreboard players operation #v study.tmp = @s study.str
scoreboard players set #three study.tmp 3
scoreboard players operation #v study.tmp /= #three study.tmp
execute store result storage study:tmp val int 1 run scoreboard players get #v study.tmp
function study:rpg/apply_attack with storage study:tmp
title @s actionbar [{"text":"힘 +1  → ","color":"red"},{"score":{"name":"@s","objective":"study.str"},"color":"white"}]
playsound minecraft:block.anvil_land player @s ~ ~ ~ 0.4 1.8
