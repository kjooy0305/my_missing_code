# study:rpg/reset — 캐릭터 초기화
# ★ 점수만 지우면 안 된다. 속성(attribute)도 반드시 되돌려야 한다.
#   안 그러면 최대 체력·이동속도가 그대로 남는다.

scoreboard players reset @s study.level
scoreboard players reset @s study.exp
scoreboard players reset @s study.expmax
scoreboard players reset @s study.mana
scoreboard players reset @s study.manamax
scoreboard players reset @s study.class
scoreboard players reset @s study.str
scoreboard players reset @s study.dex
scoreboard players reset @s study.int
scoreboard players reset @s study.points
tag @s remove study.initialized

# 속성 원복
attribute @s minecraft:max_health base set 20
attribute @s minecraft:movement_speed base set 0.1
attribute @s minecraft:attack_damage base set 1
attribute @s minecraft:knockback_resistance base set 0

tellraw @s [{"text":"[Study] ","color":"gold"},{"text":"캐릭터를 초기화했다. 잠시 후 직업 선택 창이 나타난다.","color":"white"}]
