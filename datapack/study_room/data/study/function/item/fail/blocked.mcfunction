# study:item/fail/blocked
title @s actionbar [{"text":"✖ ","color":"dark_red"},{"text":"그곳으로는 이동할 수 없다","color":"red"}]
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.5 0.5
# 마나를 돌려준다 (실패했으니까). 좋은 스킬 설계의 기본.
scoreboard players add @s study.mana 25
scoreboard players set @s study.cd3 0
