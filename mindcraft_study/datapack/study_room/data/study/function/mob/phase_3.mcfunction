# study:mob/phase_3
scoreboard players set #boss_phase study.phase 3
scoreboard players set #boss_timer study.timer 0
bossbar set study:boss color purple
bossbar set study:boss name [{"text":"고대의 감시자 ","color":"dark_purple","bold":true},{"text":"— 최후","color":"light_purple"}]
title @a title [{"text":"PHASE 3","color":"dark_purple","bold":true}]
title @a subtitle [{"text":"모든 것을 태울 것이다","color":"gray"}]
playsound minecraft:entity.ender_dragon_growl hostile @a ~ ~ ~ 3 0.7
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force @a
attribute @s minecraft:movement_speed base set 0.38
attribute @s minecraft:attack_damage base set 22
effect give @s minecraft:resistance 999999 1 true
data modify entity @e[tag=study.boss_model,limit=1,sort=nearest] transformation.scale set value [2.0f,2.0f,2.0f]
data modify entity @e[tag=study.boss_model,limit=1,sort=nearest] item set value {id:"minecraft:magma_block",count:1}
