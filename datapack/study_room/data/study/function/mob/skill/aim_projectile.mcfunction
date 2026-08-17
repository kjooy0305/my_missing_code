# study:mob/skill/aim_projectile
# 소환된 발사체에게 "앞으로 나아갈 힘"을 준다.
# 회전을 물려받게 하고, 그 방향으로 Motion 을 넣는 대신
# 여기서는 간단히 파워 값을 넣는다. (small_fireball 은 power 로 진행한다)
# 정밀 제어가 필요하면 마커+매 틱 텔레포트 방식(커스텀 투사체)을 써라 — docs 10번 참고.
data modify entity @s power set value [0.0,0.0,0.0]
tag @s remove study.projectile
