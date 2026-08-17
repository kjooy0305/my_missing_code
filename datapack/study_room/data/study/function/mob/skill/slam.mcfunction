# study:mob/skill/slam — 광역 강타
# @s = 보스, 실행 위치 = 보스 위치
scoreboard players set #boss_timer study.timer 0

# 예고 연출 (좋은 보스는 반드시 "예고"가 있다 — 플레이어가 피할 기회를 준다)
playsound minecraft:entity.ravager_roar hostile @a ~ ~ ~ 2 0.8
particle minecraft:sweep_attack ~ ~0.5 ~ 3 0.2 3 0 40 force @a
particle minecraft:block ~ ~0.1 ~ 3 0.1 3 1 120 normal @a

# 반경 5칸 안의 플레이어에게 데미지 + 넉백
# ★ damage 명령: damage <대상> <양> <종류> by <가해자>
#   by 를 지정하면 "보스에게 맞았다"로 기록되어 몹 어그로/통계가 정상 동작한다.
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] run damage @s 9 minecraft:mob_attack by @e[tag=study.boss,limit=1]

# 넉백: Motion 을 직접 조작 (플레이어는 Motion 이 잘 안 먹으니 폭발을 이용하는 게 확실하다)
execute as @a[distance=..5] at @s run summon minecraft:creeper ~ ~ ~ {Tags:["study.kb"],ExplosionRadius:0b,Fuse:0,ignited:1b,Silent:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b}]}
kill @e[tag=study.kb,type=creeper]

# 바닥에 불 남기기 (3페이즈에서만)
execute if score #boss_phase study.phase matches 3 positioned ~-2 ~ ~-2 run fill ~ ~ ~ ~4 ~ ~4 minecraft:fire replace #study:passable
