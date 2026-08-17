# study:display/npc_spawn
# ══════════════════════════════════════════════════════════
# RPG NPC 만들기 — BDEngine 캐릭터를 "말을 거는 NPC"로 만드는 방법
#
# 구성:
#   ① interaction 엔티티  = 클릭 판정용 투명 박스 (1.19.4+). 이게 핵심!
#      플레이어가 우클릭하면 그 사실이 NBT(attack/interaction)에 기록된다.
#   ② text_display        = 머리 위 이름/대화 표시
#   ③ BDEngine 모델       = 실제 외형 (또는 방어구 거치대/좀비)
#
# 옛날에는 방어구 거치대에 이름표를 달았지만, 이제는 위 3종 조합이 표준이다.
# ══════════════════════════════════════════════════════════

# ── 클릭 판정 박스 ────────────────────────────────────────
# width/height 로 판정 범위를 정한다. response=true 면 클릭 시 팔 흔드는 모션이 나온다.
summon minecraft:interaction ~ ~ ~ {Tags:["study.npc_hit","study.entity"],width:1.0f,height:2.0f,response:1b}

# ── 이름표 ───────────────────────────────────────────────
summon minecraft:text_display ~ ~2.3 ~ {Tags:["study.npc","study.entity"],text:[{text:"연구원 하늘\n",color:"yellow",bold:true},{text:"[우클릭하여 대화]",color:"gray",bold:false}],billboard:"center",alignment:"center",see_through:0b,background:1610612736,default_background:0b,text_opacity:255b,line_width:200,transformation:{translation:[0f,0f,0f],scale:[0.8f,0.8f,0.8f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},view_range:1.5f}

# ── 외형 (BDEngine 모델을 여기에 교체) ───────────────────────
# 임시로 방어구 거치대에 머리를 씌운 형태를 쓴다.
summon minecraft:armor_stand ~ ~ ~ {Tags:["study.npc_body","study.entity"],Invulnerable:1b,NoGravity:1b,Silent:1b,DisabledSlots:4144959,ShowArms:1b,NoBasePlate:1b,equipment:{head:{id:"minecraft:player_head",count:1},chest:{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:3447003}}},legs:{id:"minecraft:leather_leggings",count:1},feet:{id:"minecraft:leather_boots",count:1},mainhand:{id:"minecraft:book",count:1}}}

tellraw @s [{"text":"[NPC] ","color":"yellow"},{"text":"연구원 하늘을 배치했다. 우클릭해 보라.","color":"white"}]
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1
