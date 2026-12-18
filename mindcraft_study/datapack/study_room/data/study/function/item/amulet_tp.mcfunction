# study:item/amulet_tp
# 순간이동 부적

execute if score @s study.cd3 matches 1.. run function study:item/fail/cooldown
execute if score @s study.cd3 matches 1.. run return 0
execute unless score @s study.mana matches 25.. run function study:item/fail/mana
execute unless score @s study.mana matches 25.. run return 0

scoreboard players remove @s study.mana 25
scoreboard players set @s study.cd3 100

# 떠나는 자리에 잔상
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60 normal @a
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1

scoreboard players set #ray_mode study.tmp 3
function study:util/raycast/start
