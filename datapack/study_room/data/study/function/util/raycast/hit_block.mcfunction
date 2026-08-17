# study:util/raycast/hit_block
# 블록에 명중. 실행 위치 = 블록 내부. 보통 한 칸 뒤(^ ^ ^-0.4)가 "블록 앞면"이다.
scoreboard players set #ray_done study.tmp 1

execute if score #ray_mode study.tmp matches 1 run function study:item/effect/lightning_strike
execute if score #ray_mode study.tmp matches 2 run function study:item/effect/build_platform
execute if score #ray_mode study.tmp matches 3 run function study:item/effect/teleport_to
execute if score #ray_mode study.tmp matches 4 run function study:item/effect/soul_pull
execute if score #ray_mode study.tmp matches 5 run function study:block/place_lamp
