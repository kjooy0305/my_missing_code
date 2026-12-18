# study:item/effect/soul_pull
# 명중한 엔티티를 시전자 앞으로 끌어당긴다 (그래플링 훅 / 유인 스킬)
execute at @s anchored eyes positioned ^ ^ ^2.5 run tp @e[tag=study.ray_hit,limit=1] ~ ~ ~
particle minecraft:soul ~ ~1 ~ 0.3 0.3 0.3 0.1 30 normal @a
playsound minecraft:entity.wither.shoot player @a ~ ~ ~ 0.7 1.6
