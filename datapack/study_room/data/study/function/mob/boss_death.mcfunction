# study:mob/boss_death — 보스 사망 처리

# 남은 부속 엔티티 정리 (모델/이름표는 본체가 죽어도 안 사라진다!)
kill @e[tag=study.boss_model]
kill @e[tag=study.boss_name]
kill @e[tag=study.grunt]

# 상태 리셋
scoreboard players set #boss_phase study.phase 0
scoreboard players set #boss_timer study.timer 0
bossbar set study:boss visible false

# 보상 — 참여한 모든 플레이어에게 경험치
execute as @a[tag=study.initialized] run function study:rpg/add_exp_macro {amount:250}

# 연출
title @a title [{"text":"VICTORY","color":"gold","bold":true}]
title @a subtitle [{"text":"고대의 감시자를 물리쳤다","color":"yellow"}]
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 1
playsound minecraft:entity.ender_dragon.death master @a ~ ~ ~ 0.7 1.2
tellraw @a [{"text":"[보스] ","color":"gold","bold":true},{"text":"고대의 감시자 토벌 완료! 전원 250 경험치 획득.","color":"white","bold":false}]
