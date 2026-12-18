# study:rpg/class_mage — 마법사
execute if score @s study.class matches 1.. run return 0
scoreboard players set @s study.class 3
scoreboard players set @s study.str 3
scoreboard players set @s study.dex 5
scoreboard players set @s study.int 14
scoreboard players set @s study.manamax 100
scoreboard players operation @s study.mana = @s study.manamax
attribute @s minecraft:max_health base set 18
effect give @s minecraft:instant_health 1 10 true
function study:item/give_all
tellraw @s [{"text":"직업 결정: ","color":"gray"},{"text":"마법사","color":"aqua","bold":true},{"text":" — 마나 100, 지팡이 전부 지급. 체력은 낮다.","color":"gray","bold":false}]
playsound minecraft:entity.illusioner_prepare_blindness player @s ~ ~ ~ 1 1.5
