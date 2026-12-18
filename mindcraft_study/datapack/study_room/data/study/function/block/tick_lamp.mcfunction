# study:block/tick_lamp
# 램프의 지속 연출 + 회전 애니메이션. @s = 램프 디스플레이 엔티티.
#
# ★ 성능: 램프가 100개면 이 함수가 매 틱 100번 돈다.
#   그래서 파티클은 확률적으로만 뿌린다(아래 predicate 사용).
execute if predicate study:chance_10 run particle minecraft:end_rod ~ ~0.4 ~ 0.15 0.15 0.15 0.01 1 normal @a

# 부드러운 회전: Rotation 을 조금씩 더한다.
# ★ item_display 는 Rotation 태그 대신 transformation 의 쿼터니언을 쓰는 게 정석이지만,
#   단순 Y축 회전은 엔티티 Rotation 으로도 충분하다.
execute store result score #rot study.tmp run data get entity @s Rotation[0] 1
scoreboard players add #rot study.tmp 3
execute if score #rot study.tmp matches 360.. run scoreboard players set #rot study.tmp 0
execute store result entity @s Rotation[0] float 1 run scoreboard players get #rot study.tmp
