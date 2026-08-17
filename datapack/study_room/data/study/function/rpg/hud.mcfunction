# study:rpg/hud
# 액션바 HUD. 4틱마다 갱신 (매 틱은 낭비, 20틱은 반응이 느리다).
#
# ★ {"score":{"name":"@s","objective":"..."}} 로 점수를 텍스트에 박아 넣는다.
#   name 에 "*" 를 넣으면 안 된다(여러 대상 → 오류). @s 나 실제 이름을 쓴다.
# ★ HUD 는 켜고 끌 수 있게 만드는 게 좋다. #hud_enabled 로 제어.

execute if score #hud_enabled study.sys matches 0 run return 0

execute as @a[tag=study.initialized] run title @s actionbar [{"text":"Lv.","color":"gold"},{"score":{"name":"@s","objective":"study.level"},"color":"yellow","bold":true},{"text":"  ✦ ","color":"blue"},{"score":{"name":"@s","objective":"study.mana"},"color":"aqua"},{"text":"/","color":"dark_gray"},{"score":{"name":"@s","objective":"study.manamax"},"color":"blue"},{"text":"  ✧ ","color":"dark_green"},{"score":{"name":"@s","objective":"study.exp"},"color":"green"},{"text":"/","color":"dark_gray"},{"score":{"name":"@s","objective":"study.expmax"},"color":"dark_green"},{"text":"  ⚔","color":"red"},{"score":{"name":"@s","objective":"study.str"},"color":"white"},{"text":" ➶","color":"green"},{"score":{"name":"@s","objective":"study.dex"},"color":"white"},{"text":" ✵","color":"aqua"},{"score":{"name":"@s","objective":"study.int"},"color":"white"}]
