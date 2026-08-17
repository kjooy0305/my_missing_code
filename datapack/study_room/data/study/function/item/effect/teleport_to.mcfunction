# study:item/effect/teleport_to
# 명중 지점 "한 칸 앞"으로 이동. 블록 안에 박히지 않게 뒤로 물러난 위치를 쓴다.
#
# 캐럿 좌표는 실행자의 회전을 따르므로, ^ ^ ^-1 = 광선을 1칸 되돌린 지점.

# 안전 검사: 도착지가 통과 가능한 블록이어야 한다
execute positioned ^ ^ ^-1 if block ~ ~ ~ #study:passable run tp @s ~ ~ ~
execute positioned ^ ^ ^-1 unless block ~ ~ ~ #study:passable run function study:item/fail/blocked

particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.4 50 normal @a
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 0.8
