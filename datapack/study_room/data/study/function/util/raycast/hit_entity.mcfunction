# study:util/raycast/hit_entity
# 엔티티에 명중했을 때. 실행 위치 = 명중 지점, 실행자(@s) = 시전자(플레이어).
scoreboard players set #ray_done study.tmp 1

# 맞은 대상에 임시 태그를 붙여 다음 처리에서 지목할 수 있게 한다.
tag @e[type=#study:targets,distance=..0.7,limit=1,sort=nearest] add study.ray_hit

# ── 모드별 분기 ────────────────────────────────────────────
execute if score #ray_mode study.tmp matches 1 run function study:item/effect/lightning_strike
execute if score #ray_mode study.tmp matches 2 run function study:item/effect/build_platform
execute if score #ray_mode study.tmp matches 3 run function study:item/effect/teleport_to
execute if score #ray_mode study.tmp matches 4 run function study:item/effect/soul_pull

# 태그 정리 (반드시! 남기면 다음 시전에서 오작동한다)
tag @e[tag=study.ray_hit] remove study.ray_hit
