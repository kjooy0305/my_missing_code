# study:item/lamp_placer
# 커스텀 "블록"을 놓는 도구. 모드 5 = 램프 설치
execute if score @s study.cd2 matches 1.. run return 0
scoreboard players set @s study.cd2 8
scoreboard players set #ray_mode study.tmp 5
function study:util/raycast/start
