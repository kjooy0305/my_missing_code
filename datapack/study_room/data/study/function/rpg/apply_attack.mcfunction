# study:rpg/apply_attack
# ★ execute store result storage <스토리지> <경로> <타입> <배율> run scoreboard players get ...
#   점수(정수)를 소수로 바꾸는 유일한 방법이 이 "배율" 인수다.
#   예) 배율 0.002 + 점수 12  →  0.024 가 double 로 저장된다.
$attribute @s minecraft:attack_damage base set $(val)
