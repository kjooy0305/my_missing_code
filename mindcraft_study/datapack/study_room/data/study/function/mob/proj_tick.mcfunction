# study:mob/proj_tick
# 커스텀 투사체 1틱 처리. @s = marker, 실행 위치 = 마커 위치.
# core/tick 에서 study.proj 태그가 붙은 마커만 대상으로 호출된다.

# ── 수명 관리 (반드시! 없으면 마커가 영원히 남는다) ─────────────
scoreboard players add @s study.timer 1
execute if score @s study.timer matches 50.. run function study:mob/proj_expire
execute if score @s study.timer matches 50.. run return 0

# ── 전진 (자기 Rotation 방향으로) ───────────────────────────
tp @s ^ ^ ^0.8

# ── 궤적 연출 ────────────────────────────────────────────
particle minecraft:flame ~ ~ ~ 0.05 0.05 0.05 0.01 3 force @a
particle minecraft:smoke ~ ~ ~ 0.05 0.05 0.05 0 1 normal @a

# ── 명중 판정 ────────────────────────────────────────────
# 플레이어 명중
execute if entity @a[distance=..1.3,gamemode=!creative,gamemode=!spectator] run function study:mob/proj_hit
execute unless entity @s run return 0

# 블록 충돌
execute unless block ~ ~ ~ #study:passable run function study:mob/proj_hit
