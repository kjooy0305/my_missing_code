# study:core/tick
# 매 틱(1초 = 20틱) 실행된다. minecraft:tick 태그에 등록.
#
# ★ 성능 원칙 (이게 데이터팩 실력의 절반이다)
#   1) @e[type=...] 로 좁혀라. @e 만 쓰면 모든 엔티티를 검사한다 = 렉의 주범.
#   2) 매 틱 필요 없는 건 나눠서 실행하라 (아래 #tick 카운터 방식).
#   3) 무거운 연산은 tag=로 표시된 대상만 돌려라.
#   4) execute as @a run function ... 은 플레이어 수만큼 함수 호출이다. 필요할 때만.

# ── 전역 틱 카운터 (0~19 순환) ──────────────────────────────
scoreboard players add #tick study.sys 1
execute if score #tick study.sys matches 20.. run scoreboard players set #tick study.sys 0

# ── 매 틱 처리 ────────────────────────────────────────────
# 쿨다운 감소: 0보다 큰 플레이어만 대상으로 (조건부 셀렉터로 대상 축소)
scoreboard players remove @a[scores={study.cd1=1..}] study.cd1 1
scoreboard players remove @a[scores={study.cd2=1..}] study.cd2 1
scoreboard players remove @a[scores={study.cd3=1..}] study.cd3 1

# 조합 스킬: 웅크린 상태에서 점프 → 돌진
# 두 가지 입력(통계 + predicate)을 AND 로 묶는 예시
execute as @a[scores={study.jump=1..},tag=study.initialized] at @s if predicate study:is_sneaking run function study:rpg/skill_dash
scoreboard players set @a[scores={study.jump=1..}] study.jump 0

# 사망 감지 (deathCount 목표가 올라간 플레이어)
execute as @a[scores={study.deaths=1..},tag=study.initialized] run function study:rpg/on_death

# 커스텀 아이템 우클릭 감지 (사용 횟수가 1 이상인 플레이어만)
execute as @a[scores={study.use.carrot_on_a_stick=1..}] at @s run function study:item/detect
execute as @a[scores={study.use.warped_fungus_on_a_stick=1..}] at @s run function study:item/detect
execute as @a[scores={study.use.blaze_rod=1..}] at @s run function study:item/detect
execute as @a[scores={study.use.stick=1..}] at @s run function study:item/detect

# 보스가 살아있으면 보스 로직
execute as @e[type=zombie,tag=study.boss,limit=1] at @s run function study:mob/boss_tick

# 커스텀 투사체 (marker 기반). 없으면 셀렉터가 아무것도 안 잡으니 부하가 거의 없다.
execute as @e[type=marker,tag=study.proj] at @s run function study:mob/proj_tick

# 커스텀 블록(마법 램프) 파티클
execute as @e[type=item_display,tag=study.lamp] at @s run function study:block/tick_lamp

# 애니메이션 중인 디스플레이 엔티티
execute as @e[type=item_display,tag=study.anim] at @s run function study:display/model_animate

# ── 1초에 1번 처리 (#tick == 0 일 때만) ──────────────────────
execute if score #tick study.sys matches 0 run function study:core/tick_slow

# ── 4틱에 1번 처리 (HUD 등 잦지만 매 틱은 아까운 것) ──────────
execute if score #tick study.sys matches 0 run function study:rpg/hud
execute if score #tick study.sys matches 4 run function study:rpg/hud
execute if score #tick study.sys matches 8 run function study:rpg/hud
execute if score #tick study.sys matches 12 run function study:rpg/hud
execute if score #tick study.sys matches 16 run function study:rpg/hud
