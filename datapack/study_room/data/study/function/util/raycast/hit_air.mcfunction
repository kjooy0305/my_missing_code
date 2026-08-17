# study:util/raycast/hit_air
# 사거리 끝까지 아무것도 못 맞춤. 실패 피드백을 주는 게 좋은 UX다.
scoreboard players set #ray_done study.tmp 1
execute if score #ray_mode study.tmp matches 1 run function study:item/effect/lightning_strike
execute if score #ray_mode study.tmp matches 2 run function study:item/effect/build_platform
execute if score #ray_mode study.tmp matches 3 run function study:item/effect/teleport_to
execute if score #ray_mode study.tmp matches 4.. run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.6
