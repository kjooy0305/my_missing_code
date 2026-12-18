# study:util/macro_mark
# 절대 좌표를 변수로 넣는 예. 이전에는 불가능했던 일이다.
$tellraw @s [{"text":"내 좌표: ","color":"gray"},{"text":"$(x) $(y) $(z)","color":"aqua"}]
$particle minecraft:end_rod $(x) $(y) $(z) 0.2 0.2 0.2 0.01 20 normal @a
