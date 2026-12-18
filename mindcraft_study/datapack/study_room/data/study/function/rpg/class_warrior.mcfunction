# study:rpg/class_warrior — 전사
execute if score @s study.class matches 1.. run return 0
scoreboard players set @s study.class 1
scoreboard players set @s study.str 12
scoreboard players set @s study.dex 6
scoreboard players set @s study.int 3
scoreboard players set @s study.manamax 30
scoreboard players operation @s study.mana = @s study.manamax
attribute @s minecraft:max_health base set 30
attribute @s minecraft:knockback_resistance base set 0.2
effect give @s minecraft:instant_health 1 10 true
tellraw @s [{"text":"직업 결정: ","color":"gray"},{"text":"전사","color":"red","bold":true},{"text":" — 높은 체력과 물리 공격력. 웅크리며 점프하면 [돌진].","color":"gray","bold":false}]
playsound minecraft:item.armor.equip_netherite player @s ~ ~ ~ 1 1
