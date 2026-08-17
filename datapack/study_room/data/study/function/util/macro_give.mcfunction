# study:util/macro_give
# 아이템 ID 자체를 변수로 받는다. 상점/보상 시스템의 기반이 된다.
$give @s $(item) $(amount)
$tellraw @s [{"text":"지급: ","color":"gray"},{"text":"$(item) x$(amount)","color":"green"}]
