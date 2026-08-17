# study:mob/skill/spawn_fireball
# 현재 회전 방향으로 작은 화염구 1발.
# ★ small_fireball 의 Motion 을 캐럿 좌표로 직접 줄 수 없어서, 소환 후 회전을 이용해 밀어낸다.
#   가장 간단한 방법: 소환 위치를 앞으로 살짝 밀고 Motion 을 회전에 맞춰 계산 → 여기서는
#   대신 "발사체를 앞으로 이동시키는 커스텀 투사체" 방식을 쓴다 (더 정확하고 제어가 쉽다).
summon minecraft:small_fireball ^ ^ ^1 {Tags:["study.entity","study.projectile"],power:[0.0,0.0,0.0],Owner:[I;0,0,0,0]}
execute as @e[type=small_fireball,tag=study.projectile,distance=..2,limit=1,sort=nearest] run function study:mob/skill/aim_projectile
