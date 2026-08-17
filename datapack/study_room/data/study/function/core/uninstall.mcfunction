# study:core/uninstall
# 데이터팩을 완전히 제거하기 전에 실행한다.
# ★ 좋은 데이터팩은 반드시 uninstall 을 제공한다. 스코어보드/팀/보스바/엔티티가 월드에 남기 때문.
# 사용: /function study:core/uninstall  →  이후 데이터팩 파일 삭제 → /reload

# 소환된 엔티티 정리
kill @e[tag=study.entity]
kill @e[tag=study.npc]
kill @e[tag=study.boss]
kill @e[tag=study.lamp]
kill @e[tag=study.anim]

# 보스바 제거
bossbar remove study:boss

# 팀 제거
team remove study_npc
team remove study_boss
team remove study_hidden

# 스코어보드 목표 제거
scoreboard objectives remove study.sys
scoreboard objectives remove study.tmp
scoreboard objectives remove study.id
scoreboard objectives remove study.level
scoreboard objectives remove study.exp
scoreboard objectives remove study.expmax
scoreboard objectives remove study.mana
scoreboard objectives remove study.manamax
scoreboard objectives remove study.class
scoreboard objectives remove study.str
scoreboard objectives remove study.dex
scoreboard objectives remove study.int
scoreboard objectives remove study.points
scoreboard objectives remove study.cd1
scoreboard objectives remove study.cd2
scoreboard objectives remove study.cd3
scoreboard objectives remove study.hp
scoreboard objectives remove study.phase
scoreboard objectives remove study.timer
scoreboard objectives remove study.anim
scoreboard objectives remove study.use.carrot_on_a_stick
scoreboard objectives remove study.use.warped_fungus_on_a_stick
scoreboard objectives remove study.use.stick
scoreboard objectives remove study.use.blaze_rod
scoreboard objectives remove study.use.book
scoreboard objectives remove study.sneak
scoreboard objectives remove study.jump
scoreboard objectives remove study.deaths
scoreboard objectives remove study.kills

# 플레이어 태그 정리
tag @a remove study.in_room
tag @a remove study.initialized

# 스토리지 비우기
data remove storage study:config version

tellraw @a [{"text":"[Study] ","color":"gold"},{"text":"제거 완료. 이제 데이터팩 파일을 삭제하고 /reload 하세요.","color":"white"}]
