# study:item/wand_lightning
# 번개 지팡이 — 마나/쿨다운 검사 후 레이캐스트

# ── 쿨다운 검사 ───────────────────────────────────────────
execute if score @s study.cd1 matches 1.. run function study:item/fail/cooldown
execute if score @s study.cd1 matches 1.. run return 0

# ── 마나 검사 ─────────────────────────────────────────────
execute unless score @s study.mana matches 15.. run function study:item/fail/mana
execute unless score @s study.mana matches 15.. run return 0

# ── 소모 ──────────────────────────────────────────────────
scoreboard players remove @s study.mana 15
scoreboard players set @s study.cd1 60

# ── 시전 연출 ─────────────────────────────────────────────
playsound minecraft:entity.illusioner_cast_spell player @a ~ ~ ~ 1 1.4
particle minecraft:electric_spark ~ ~1.2 ~ 0.3 0.3 0.3 0.02 20 normal @a

# ── 레이캐스트 발사 (모드 1 = 번개) ─────────────────────────
scoreboard players set #ray_mode study.tmp 1
function study:util/raycast/start
