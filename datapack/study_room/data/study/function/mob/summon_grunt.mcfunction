# study:mob/summon_grunt — 하수인 (약한 커스텀 몹)
# 커스텀 몹의 최소 형태: 바닐라 몹 + 속성 + 장비 + 태그 + 드롭 테이블
summon minecraft:husk ~ ~ ~ {Tags:["study.grunt","study.entity"],CustomName:{text:"감시자의 하수인",color:"gray"},CustomNameVisible:0b,PersistenceRequired:1b,Health:30f,attributes:[{id:"minecraft:max_health",base:30},{id:"minecraft:attack_damage",base:5},{id:"minecraft:movement_speed",base:0.3},{id:"minecraft:follow_range",base:32}],equipment:{head:{id:"minecraft:soul_lantern",count:1}},DeathLootTable:"study:custom/grunt_drop"}
particle minecraft:soul ~ ~0.5 ~ 0.3 0.5 0.3 0.05 30 normal @a
playsound minecraft:entity.zombie_villager.converted hostile @a ~ ~ ~ 1 0.6
