# study:display/model_animate
# ══════════════════════════════════════════════════════════
# 디스플레이 엔티티 애니메이션 = ModelEngine 의 애니메이션에 해당하는 부분
#
# 핵심: transformation 을 조금씩 바꾸면 마인크래프트가 자동으로 "보간"해 준다.
#   interpolation_duration = 몇 틱에 걸쳐 부드럽게 움직일지
#   start_interpolation    = 지금부터 보간 시작 (0 을 넣으면 즉시 시작)
#
# 이 두 값을 넣지 않으면 순간이동처럼 뚝뚝 끊긴다. 애니메이션의 90%가 이것이다.
# ══════════════════════════════════════════════════════════

# @s = 애니메이션 대상 (study.anim 태그가 붙은 디스플레이 엔티티)

# 애니메이션 프레임 카운터 (0~59)
scoreboard players add @s study.anim 1
execute if score @s study.anim matches 60.. run scoreboard players set @s study.anim 0

# 보간 설정 — 4틱에 걸쳐 부드럽게
data modify entity @s interpolation_duration set value 4
data modify entity @s start_interpolation set value 0

# ── 상하 부유(bobbing) + 회전 ─────────────────────────────
# 실제로는 사인파를 쓰고 싶지만 데이터팩에 삼각함수가 없다.
# 그래서 구간을 나눠 계단식으로 근사한다. (프레임 수를 늘리면 부드러워진다)
execute if score @s study.anim matches 0..14 run data modify entity @s transformation.translation[1] set value 1.40f
execute if score @s study.anim matches 15..29 run data modify entity @s transformation.translation[1] set value 1.55f
execute if score @s study.anim matches 30..44 run data modify entity @s transformation.translation[1] set value 1.65f
execute if score @s study.anim matches 45..59 run data modify entity @s transformation.translation[1] set value 1.55f

# Y축 회전 (쿼터니언 대신 Rotation 으로 간단히)
execute store result score #r study.tmp run data get entity @s Rotation[0] 1
scoreboard players add #r study.tmp 2
execute if score #r study.tmp matches 360.. run scoreboard players set #r study.tmp 0
execute store result entity @s Rotation[0] float 1 run scoreboard players get #r study.tmp
