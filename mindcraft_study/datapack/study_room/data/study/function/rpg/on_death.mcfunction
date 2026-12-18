# study:rpg/on_death — 사망 처리
# deathCount 목표(study.deaths)가 1 이상이 되면 호출된다.

scoreboard players set @s study.deaths 0

# 마나 회복
scoreboard players operation @s study.mana = @s study.manamax

# 경험치 10% 손실
scoreboard players operation #loss study.tmp = @s study.exp
scoreboard players set #ten study.tmp 10
scoreboard players operation #loss study.tmp /= #ten study.tmp
scoreboard players operation @s study.exp -= #loss study.tmp
execute if score @s study.exp matches ..-1 run scoreboard players set @s study.exp 0

# 쿨다운 초기화
scoreboard players set @s study.cd1 0
scoreboard players set @s study.cd2 0
scoreboard players set @s study.cd3 0

tellraw @s [{"text":"[사망] ","color":"dark_red"},{"text":"경험치 ","color":"gray"},{"score":{"name":"#loss","objective":"study.tmp"},"color":"red"},{"text":" 을 잃었다.","color":"gray"}]
