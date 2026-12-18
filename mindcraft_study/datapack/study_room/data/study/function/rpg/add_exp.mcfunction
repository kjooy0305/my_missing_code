# study:rpg/add_exp
# 경험치 획득 + 레벨업 판정 (여러 레벨 한 번에 오를 수 있게 재귀)
#
# 사용법 1) 고정값:  scoreboard players add @s study.exp 30  후 이 함수 호출
# 사용법 2) 매크로:  function study:rpg/add_exp_macro {amount:30}   ← 아래 파일 참고

# 레벨업 조건: exp >= expmax
execute if score @s study.exp >= @s study.expmax run function study:rpg/level_up
