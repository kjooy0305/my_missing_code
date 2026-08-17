# study:mob/skill/volley — 화염구 탄막 (원형 8방향 발사)
scoreboard players set #boss_timer study.timer 0
playsound minecraft:entity.blaze_shoot hostile @a ~ ~ ~ 2 0.7

# ★ 원형 발사 관용구: rotated 로 회전만 바꿔가며 같은 명령을 반복한다.
#   rotated <yaw> <pitch> — 절대 회전. rotated ~45 ~ 는 현재에서 45도 더.
execute rotated 0 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 45 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 90 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 135 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 180 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 225 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 270 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
execute rotated 315 0 positioned ~ ~1.5 ~ run function study:mob/skill/spawn_fireball
