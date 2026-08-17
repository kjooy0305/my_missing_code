# study:mob/phase_2
scoreboard players set #boss_phase study.phase 2
scoreboard players set #boss_timer study.timer 0
bossbar set study:boss color yellow
bossbar set study:boss name [{"text":"고대의 감시자 ","color":"gold","bold":true},{"text":"— 격노","color":"yellow"}]
title @a title [{"text":"PHASE 2","color":"gold","bold":true}]
title @a subtitle [{"text":"감시자가 분노한다","color":"gray"}]
playsound minecraft:entity.wither.ambient hostile @a ~ ~ ~ 3 0.8
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 3 force @a
# 속성 강화 = 페이즈 버프
attribute @s minecraft:movement_speed base set 0.32
attribute @s minecraft:attack_damage base set 18
effect give @s minecraft:fire_resistance 999999 0 true
# 모델도 커진다 (연출)
data modify entity @e[tag=study.boss_model,limit=1,sort=nearest] transformation.scale set value [1.7f,1.7f,1.7f]
