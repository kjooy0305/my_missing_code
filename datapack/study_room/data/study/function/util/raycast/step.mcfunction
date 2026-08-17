# study:util/raycast/step
# 재귀 1스텝. 0.4칸씩 전진하며 최대 150회 = 60블록 사거리.
#
# ★ #ray_done 플래그가 중요하다.
#   재귀에서 return 은 "현재 프레임"만 종료하므로, 부모 프레임이 계속 실행된다.
#   전역 플래그로 막지 않으면 명중 처리가 여러 번 실행되는 버그가 생긴다.

execute if score #ray_done study.tmp matches 1 run return 0

scoreboard players add #ray_dist study.tmp 1

# ── 1) 엔티티 명중 검사 (블록보다 먼저 = 몹이 벽에 붙어 있어도 맞는다)
execute if entity @e[type=#study:targets,distance=..0.7,limit=1] run function study:util/raycast/hit_entity
execute if score #ray_done study.tmp matches 1 run return 0

# ── 2) 블록 충돌 검사
execute unless block ~ ~ ~ #study:passable run function study:util/raycast/hit_block
execute if score #ray_done study.tmp matches 1 run return 0

# ── 3) 최대 사거리 도달 → 허공 처리
execute if score #ray_dist study.tmp matches 150.. run function study:util/raycast/hit_air
execute if score #ray_done study.tmp matches 1 run return 0

# ── 4) 계속 전진 (재귀)
# 궤적을 보고 싶으면 아래 줄의 주석을 풀어라. 디버깅에 매우 유용하다.
# particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force @a
execute positioned ^ ^ ^0.4 run function study:util/raycast/step
