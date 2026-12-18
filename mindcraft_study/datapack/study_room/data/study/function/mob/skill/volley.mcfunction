# study:mob/skill/volley — 화염 탄막 (원형 8방향)
#
# ★ 커스텀 투사체를 쓰는 이유
#   바닐라 small_fireball 은 power(가속도 벡터)로 날아간다. 그 벡터를 데이터팩에서
#   방향에 맞게 계산해 넣기가 매우 번거롭다(삼각함수가 없다).
#   그래서 marker 를 매 틱 앞으로 tp 하는 방식을 쓴다.
#     · marker 는 렌더링·충돌·AI 가 전혀 없어 가장 가볍다
#     · 속도·궤적·명중 판정을 100% 내가 제어한다
#     · 탄막 슈팅 수준의 패턴도 만들 수 있다
#
# ★ 방향을 유지하는 방법
#   summon 시 Rotation 을 명시적으로 넣는다. 그러면 proj_tick 의 tp @s ^ ^ ^0.8 이
#   그 방향으로 나아간다. (아래는 원형 발사라 절대 각도를 그대로 쓴다)

scoreboard players set #boss_timer study.timer 0
playsound minecraft:entity.blaze_shoot hostile @a ~ ~ ~ 2 0.7
particle minecraft:flame ~ ~1.5 ~ 0.4 0.4 0.4 0.02 40 force @a

execute positioned ~ ~1.5 ~ rotated 0 0   run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[0f,0f]}
execute positioned ~ ~1.5 ~ rotated 45 0  run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[45f,0f]}
execute positioned ~ ~1.5 ~ rotated 90 0  run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[90f,0f]}
execute positioned ~ ~1.5 ~ rotated 135 0 run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[135f,0f]}
execute positioned ~ ~1.5 ~ rotated 180 0 run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[180f,0f]}
execute positioned ~ ~1.5 ~ rotated 225 0 run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[225f,0f]}
execute positioned ~ ~1.5 ~ rotated 270 0 run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[270f,0f]}
execute positioned ~ ~1.5 ~ rotated 315 0 run summon minecraft:marker ^ ^ ^1 {Tags:["study.proj","study.entity"],Rotation:[315f,0f]}
