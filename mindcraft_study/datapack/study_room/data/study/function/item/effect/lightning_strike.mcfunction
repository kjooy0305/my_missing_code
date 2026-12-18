# study:item/effect/lightning_strike
# 명중 지점에 번개. 실행 위치 = 명중 지점, @s = 시전자.

# 번개 소환. 실제 번개는 불을 붙이고 데미지를 주는 진짜 엔티티다.
summon minecraft:lightning_bolt ~ ~ ~

# 불이 붙는 게 싫으면 위 줄 대신 아래 두 줄을 쓴다 (연출 + 직접 데미지):
# particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a
# execute as @e[type=#study:targets,distance=..3] run damage @s 12 minecraft:magic by @p

# 추가 광역 데미지 — damage 명령(1.19.4+)은 "누가 때렸는지"까지 지정할 수 있어
# 몹의 어그로가 시전자에게 정상적으로 잡힌다. by <엔티티> 를 꼭 써라.
execute as @e[type=#study:targets,distance=..3.5] run damage @s 6 minecraft:magic by @p

particle minecraft:electric_spark ~ ~ ~ 1 1 1 0.1 40 normal @a
