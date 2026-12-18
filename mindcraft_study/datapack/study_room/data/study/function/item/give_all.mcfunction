# study:item/give_all
# ══════════════════════════════════════════════════════════
# 커스텀 아이템 전체 지급.  /function study:item/give_all
#
# ★ 아이템 컴포넌트 문법 (1.20.5 이후 ~ 26.x)
#   /give @s <아이템>[컴포넌트=값,컴포넌트=값,...]
#   NBT(tag={})는 폐지되었다. 이제 전부 "컴포넌트"다.
#
# ★ 버전 주의 — 텍스트 컴포넌트 표기
#   1.21.5 이상: item_name={text:"이름",color:"aqua"}      ← NBT 형태 (이 파일이 쓰는 방식)
#   1.20.5~1.21.4: item_name='{"text":"이름","color":"aqua"}'  ← JSON 문자열 형태
#   26.2에서 오류가 나면 위 두 형태를 바꿔서 시도하라. 그것 말고는 동일하다.
#
# ★ item_name vs custom_name
#   item_name  = 아이템의 "본래 이름". 기울임체 안 붙고 모루로 지운다고 안 사라진다. ← 커스텀 아이템은 이걸 써라
#   custom_name = 모루로 이름 바꾼 것과 동일. 기울임체가 붙는다.
#
# ★ custom_data = 게임플레이에 영향 없는 "내 마음대로 쓰는 표식".
#   커스텀 아이템 판별의 표준 방법. study_id 로 구분한다.
# ══════════════════════════════════════════════════════════

# ── 1. 번개 지팡이 ────────────────────────────────────────
give @s minecraft:carrot_on_a_stick[minecraft:item_name={text:"번개 지팡이",color:"aqua",bold:true},minecraft:lore=[{text:"우클릭 — 조준한 지점에 번개",color:"gray",italic:false},{text:"마나 15  ·  쿨다운 3초",color:"blue",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"wand_lightning"},minecraft:enchantment_glint_override=true,minecraft:item_model="study:magic_wand",minecraft:max_stack_size=1]

# ── 2. 건축 지팡이 ────────────────────────────────────────
give @s minecraft:warped_fungus_on_a_stick[minecraft:item_name={text:"건축 지팡이",color:"green",bold:true},minecraft:lore=[{text:"우클릭 — 조준한 곳에 5x5 발판 생성",color:"gray",italic:false},{text:"허공에 다리를 놓을 때 쓴다",color:"dark_gray",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"wand_build"},minecraft:enchantment_glint_override=true,minecraft:item_model="study:magic_wand",minecraft:max_stack_size=1]

# ── 3. 순간이동 부적 ──────────────────────────────────────
give @s minecraft:blaze_rod[minecraft:item_name={text:"순간이동 부적",color:"light_purple",bold:true},minecraft:lore=[{text:"우클릭 — 조준한 지점으로 이동",color:"gray","italic":false},{text:"마나 25  ·  쿨다운 5초",color:"blue",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"amulet_tp"},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]

# ── 4. 램프 설치기 (커스텀 "블록"을 놓는 도구) ────────────────
give @s minecraft:stick[minecraft:item_name={text:"마법 램프 설치기",color:"yellow",bold:true},minecraft:lore=[{text:"우클릭 — 조준한 블록 위에 마법 램프 설치",color:"gray",italic:false},{text:"디스플레이 엔티티로 만든 '가짜 블록'",color:"dark_gray",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"lamp_placer"},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]

# ── 5. 영혼검 — 컴포넌트만으로 완성되는 무기 (트리거 불필요) ────
# attribute_modifiers 로 공격력/속도/체력/이동속도까지 직접 지정한다.
# ★ 1.21 이후 속성 ID: minecraft:attack_damage (구버전 generic.attack_damage)
give @s minecraft:netherite_sword[minecraft:item_name={text:"영혼검",color:"dark_red",bold:true},minecraft:lore=[{text:"적을 처치할 때마다 생명을 흡수한다",color:"gray",italic:false},{text:"공격력 +11  ·  이동속도 +10%",color:"dark_green",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"sword_soul"},minecraft:attribute_modifiers=[{type:"minecraft:attack_damage",id:"study:soul_dmg",amount:8,operation:"add_value",slot:"mainhand"},{type:"minecraft:attack_speed",id:"study:soul_spd",amount:-2.2,operation:"add_value",slot:"mainhand"},{type:"minecraft:movement_speed",id:"study:soul_move",amount:0.1,operation:"add_multiplied_base",slot:"mainhand"}],minecraft:enchantments={levels:{"minecraft:sharpness":3,"minecraft:looting":2}},minecraft:unbreakable={},minecraft:rarity="epic"]

# ── 6. 학습 안내서 ────────────────────────────────────────
function study:util/give_book

tellraw @s [{"text":"[Study] ","color":"gold"},{"text":"커스텀 아이템 6종을 지급했습니다.","color":"white"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5
