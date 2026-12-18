# study:block/place_lamp_at
# 실행 위치 = 블록 중앙(align xyz + 0.5 오프셋으로 정확히 맞춘 상태)
#
# ★ align xyz  = 좌표를 블록 격자에 맞춰 내림. 커스텀 블록 배치의 필수 기법.
#   여기에 ~0.5 를 더하면 블록 정중앙이 된다.

# 같은 자리에 이미 있으면 설치 안 함
execute if entity @e[type=item_display,tag=study.lamp,distance=..0.6] run return run title @s actionbar [{"text":"이미 램프가 있다","color":"red"}]

# 보이는 부분
summon minecraft:item_display ~ ~ ~ {Tags:["study.lamp","study.entity"],item:{id:"minecraft:sea_lantern",count:1},item_display:"none",transformation:{translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15}}

# 빛 (light 블록은 보이지 않는 광원 블록. 커스텀 블록 조명의 정석)
setblock ~ ~ ~ minecraft:light[level=15] keep

title @s actionbar [{"text":"✦ 마법 램프 설치","color":"yellow"}]
playsound minecraft:block.amethyst_block.place block @a ~ ~ ~ 1 1.4
particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.02 15 normal @a
