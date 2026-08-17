# study:rpg/class_archer — 궁수
execute if score @s study.class matches 1.. run return 0
scoreboard players set @s study.class 2
scoreboard players set @s study.str 6
scoreboard players set @s study.dex 12
scoreboard players set @s study.int 5
scoreboard players set @s study.manamax 40
scoreboard players operation @s study.mana = @s study.manamax
attribute @s minecraft:max_health base set 24
attribute @s minecraft:movement_speed base set 0.12
effect give @s minecraft:instant_health 1 10 true
give @s minecraft:bow[minecraft:item_name={text:"수렵궁",color:"green"},minecraft:enchantments={levels:{"minecraft:power":2,"minecraft:infinity":1}},minecraft:unbreakable={}]
give @s minecraft:arrow 1
tellraw @s [{"text":"직업 결정: ","color":"gray"},{"text":"궁수","color":"green","bold":true},{"text":" — 빠른 이동속도. 무한 화살 활 지급.","color":"gray","bold":false}]
playsound minecraft:entity.arrow.shoot player @s ~ ~ ~ 1 1
