# study:rpg/mana_regen
# 1초에 지능(int) / 2 만큼 마나 회복. 최대치를 넘지 않게 자른다.

# 회복량 = int / 2 (최소 1)
scoreboard players operation #regen study.tmp = @s study.int
scoreboard players set #two study.tmp 2
scoreboard players operation #regen study.tmp /= #two study.tmp
execute if score #regen study.tmp matches ..0 run scoreboard players set #regen study.tmp 1

scoreboard players operation @s study.mana += #regen study.tmp

# ★ 상한 클램프 관용구: 현재값 > 최대값 이면 최대값을 대입
execute if score @s study.mana > @s study.manamax run scoreboard players operation @s study.mana = @s study.manamax
