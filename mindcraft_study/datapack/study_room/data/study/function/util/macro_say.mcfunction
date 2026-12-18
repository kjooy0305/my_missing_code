# study:util/macro_say
# 스토리지의 value 를 메시지에 꽂아 넣는다.
$tellraw @s [{"text":"매크로로 받은 값: ","color":"gray"},{"text":"$(value)","color":"yellow","bold":true}]
