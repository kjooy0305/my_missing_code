# study:mob/proj_hit — 투사체 명중
# @s = marker, 실행 위치 = 명중 지점

# 데미지 (가해자를 보스로 지정해 어그로·통계를 정상화)
execute as @a[distance=..2,gamemode=!creative,gamemode=!spectator] run damage @s 5 minecraft:magic by @e[type=zombie,tag=study.boss,limit=1]

particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 force @a
particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.08 25 force @a
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.5 1.5

# 마커 제거 (필수)
kill @s
