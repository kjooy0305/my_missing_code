# study:rpg/init_player
# 신규 플레이어 초기화. tick_slow 에서 "level 점수가 아예 없는 플레이어"를 찾아 호출한다.
#
# ★ 신규 감지 관용구
#   execute as @a unless score @s <목표> matches -2147483648.. run function ...
#   → "점수가 존재하지 않음"을 판정하는 표준 방법. int 전체 범위에 안 걸리면 미설정이다.

scoreboard players set @s study.level 1
scoreboard players set @s study.exp 0
scoreboard players set @s study.expmax 100
scoreboard players set @s study.mana 50
scoreboard players set @s study.manamax 50
scoreboard players set @s study.class 0
scoreboard players set @s study.str 5
scoreboard players set @s study.dex 5
scoreboard players set @s study.int 5
scoreboard players set @s study.points 0
scoreboard players set @s study.cd1 0
scoreboard players set @s study.cd2 0
scoreboard players set @s study.cd3 0
tag @s add study.initialized

# 최대 체력을 속성으로 관리 (RPG의 기본)
# ★ 1.21 이후 속성 ID에서 generic. 접두사가 사라졌다.
#   구버전: minecraft:generic.max_health / 신버전: minecraft:max_health
attribute @s minecraft:max_health base set 20
attribute @s minecraft:attack_damage base set 1

tellraw @s [{"text":"","color":"white"},{"text":"════════════════════════\n","color":"dark_gray"},{"text":" Study Room 에 접속했습니다\n","color":"gold","bold":true},{"text":" 직업을 선택하세요: ","color":"gray","bold":false},{"text":"[전사]","color":"red","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_warrior"}},{"text":" "},{"text":"[궁수]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_archer"}},{"text":" "},{"text":"[마법사]","color":"aqua","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_mage"}},{"text":"\n════════════════════════","color":"dark_gray","bold":false}]
