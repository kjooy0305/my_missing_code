# study:util/cleanup
# 이 데이터팩이 만든 엔티티만 정리한다. (플레이어 소유물은 건드리지 않는다)
#
# ★ 이래서 소환할 때 모든 엔티티에 study.entity 태그를 붙였다.
#   태그 규칙을 정해 두면 청소가 한 줄로 끝난다. 반드시 습관화하라.
kill @e[tag=study.entity]
kill @e[tag=study.model]
kill @e[tag=study.model_part]
kill @e[tag=study.npc_hit]
kill @e[tag=study.npc_body]
bossbar set study:boss visible false
scoreboard players set #boss_phase study.phase 0
tellraw @s [{"text":"[Study] ","color":"gold"},{"text":"학습용 엔티티를 모두 정리했다.","color":"white"}]
