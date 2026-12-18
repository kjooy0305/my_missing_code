# study:mob/skill/summon_minions — 하수인 소환
scoreboard players set #boss_timer study.timer 0

# 하수인이 너무 많으면 소환하지 않는다 (필수! 안 그러면 서버가 죽는다)
execute if entity @e[tag=study.grunt,distance=..30,limit=6] run return 0

playsound minecraft:entity.evoker_prepare_summon hostile @a ~ ~ ~ 2 1
title @a actionbar [{"text":"감시자가 하수인을 부른다!","color":"red"}]

# 보스 주변 4방향에 소환
execute positioned ~3 ~ ~0 run function study:mob/summon_grunt
execute positioned ~-3 ~ ~0 run function study:mob/summon_grunt
execute positioned ~0 ~ ~3 run function study:mob/summon_grunt
execute positioned ~0 ~ ~-3 run function study:mob/summon_grunt
