# study:item/wand_build
# 건축 지팡이 — 조준한 곳에 5x5 발판 생성 (쿨다운만, 마나 없음)

execute if score @s study.cd2 matches 1.. run function study:item/fail/cooldown
execute if score @s study.cd2 matches 1.. run return 0
scoreboard players set @s study.cd2 10

playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 1 1.2

scoreboard players set #ray_mode study.tmp 2
function study:util/raycast/start
