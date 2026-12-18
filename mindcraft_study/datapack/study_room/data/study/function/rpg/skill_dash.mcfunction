# study:rpg/skill_dash — 돌진
# 발동 조건: 웅크린 상태에서 점프 (아이템 없이 쓰는 스킬의 예)
#
# ★ 조합 스킬 만드는 방법
#   jump 통계 + is_sneaking predicate 를 AND 로 묶는다.
#   아이템 우클릭 외에도 이런 식으로 다양한 입력을 만들 수 있다.

execute if score @s study.cd2 matches 1.. run return 0
execute unless score @s study.mana matches 20.. run return run function study:item/fail/mana

scoreboard players remove @s study.mana 20
scoreboard players set @s study.cd2 60

# 바라보는 방향으로 4칸 이동 (도착지가 통과 가능한 블록일 때만)
execute positioned ^ ^ ^4 if block ~ ~ ~ #study:passable run tp @s ~ ~ ~
execute positioned ^ ^ ^4 unless block ~ ~ ~ #study:passable positioned ^ ^ ^2 if block ~ ~ ~ #study:passable run tp @s ~ ~ ~

particle minecraft:cloud ~ ~0.5 ~ 0.3 0.3 0.3 0.1 40 normal @a
particle minecraft:crit ~ ~1 ~ 0.4 0.4 0.4 0.2 20 normal @a
playsound minecraft:entity.player.attack_sweep player @a ~ ~ ~ 1 1.4
title @s actionbar [{"text":"→ 돌진","color":"aqua"}]
