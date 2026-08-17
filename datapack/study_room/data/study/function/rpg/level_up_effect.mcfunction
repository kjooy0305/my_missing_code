# study:rpg/level_up_effect
# #study:on_level_up 태그로 호출되는 연출부. 로직과 연출을 분리하면 유지보수가 쉽다.

title @s title [{"text":"LEVEL UP","color":"gold","bold":true}]
title @s subtitle [{"text":"Lv. ","color":"yellow"},{"score":{"name":"@s","objective":"study.level"},"color":"white","bold":true},{"text":"  (스탯 포인트 +3)","color":"gray","bold":false}]
playsound minecraft:entity.player.levelup player @a ~ ~ ~ 1 1
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.3 120 normal @a
particle minecraft:end_rod ~ ~0.1 ~ 0.6 0.1 0.6 0.05 60 normal @a

tellraw @s [{"text":"[스탯] ","color":"gold"},{"text":"[힘+1]","color":"red","click_event":{"action":"run_command","command":"/function study:rpg/spend_str"}},{"text":" "},{"text":"[민첩+1]","color":"green","click_event":{"action":"run_command","command":"/function study:rpg/spend_dex"}},{"text":" "},{"text":"[지능+1]","color":"aqua","click_event":{"action":"run_command","command":"/function study:rpg/spend_int"}}]
