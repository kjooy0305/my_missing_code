# study:item/detect
# ══════════════════════════════════════════════════════════
# 커스텀 아이템 "우클릭 감지"의 표준 기법
#
# 마인크래프트에는 "우클릭 이벤트" 같은 게 없다. 그래서 우회한다:
#   1) minecraft.used:<아이템> 통계 목표를 만든다 (core/load 에서 했다)
#   2) 그 아이템을 우클릭하면 점수가 +1 된다
#   3) tick 에서 점수 1 이상인 플레이어를 잡아 이 함수를 돌린다
#   4) 처리 후 점수를 0으로 되돌린다  ← 이걸 잊으면 매 틱 발동한다!
#
# 우클릭에 반응하는 아이템만 쓸 수 있다:
#   carrot_on_a_stick / warped_fungus_on_a_stick — 반응 확실, 쿨다운 없음 (가장 선호됨)
#   blaze_rod, stick 등 일반 아이템 — 아무 동작 없는 아이템도 used 통계는 올라간다
#   ※ 음식·활·물약은 자체 동작이 있어 부작용이 생긴다. 피하라.
#
# 어떤 커스텀 아이템인지 구분 = SelectedItem(주 손 아이템)의 custom_data 를 NBT 매칭
# ══════════════════════════════════════════════════════════

# ── 사용 횟수 리셋 (제일 먼저! 아래에서 return 되어도 반드시 리셋되게) ──
scoreboard players set @s study.use.carrot_on_a_stick 0
scoreboard players set @s study.use.warped_fungus_on_a_stick 0
scoreboard players set @s study.use.blaze_rod 0
scoreboard players set @s study.use.stick 0

# ── study_id 로 분기 ──────────────────────────────────────
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{study_id:"wand_lightning"}}}}] run function study:item/wand_lightning
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{study_id:"wand_build"}}}}] run function study:item/wand_build
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{study_id:"amulet_tp"}}}}] run function study:item/amulet_tp
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{study_id:"lamp_placer"}}}}] run function study:item/lamp_placer
