# study:util/room_setup
# ══════════════════════════════════════════════════════════
# 평지 맵에 학습실(아레나 + 실험대)을 짓는다.
# 실행 위치를 기준으로 짓기 때문에, 원하는 자리에 서서 실행하면 된다.
#
# ★ fill 로 큰 구조를 지을 때 주의
#   fill 은 한 번에 최대 32768 블록까지다. 그보다 크면 여러 번 나눠야 한다.
#   (32x32x32 = 32768 이므로 실질적으로 32칸 정육면체가 한계)
# ══════════════════════════════════════════════════════════

# ── 바닥 정리 (21x21) ─────────────────────────────────────
fill ~-10 ~-1 ~-10 ~10 ~-1 ~10 minecraft:polished_deepslate
fill ~-10 ~ ~-10 ~10 ~6 ~10 minecraft:air

# ── 테두리 벽 (outline 모드로 겉면만) ────────────────────────
fill ~-10 ~ ~-10 ~10 ~5 ~10 minecraft:deepslate_bricks outline
# 벽 안쪽을 다시 비운다 (outline 은 겉면만 채우니 이미 비어 있지만 확실히)
fill ~-9 ~ ~-9 ~9 ~5 ~9 minecraft:air

# ── 천장 조명 ────────────────────────────────────────────
fill ~-10 ~6 ~-10 ~10 ~6 ~10 minecraft:smooth_stone
setblock ~-5 ~5 ~-5 minecraft:sea_lantern
setblock ~5 ~5 ~-5 minecraft:sea_lantern
setblock ~-5 ~5 ~5 minecraft:sea_lantern
setblock ~5 ~5 ~5 minecraft:sea_lantern
setblock ~ ~5 ~ minecraft:sea_lantern

# ── 아레나 원형 표시 (중앙) ─────────────────────────────────
fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:polished_blackstone
fill ~-3 ~-1 ~-3 ~3 ~-1 ~3 minecraft:chiseled_polished_blackstone

# ── 실험대: 커맨드 블록 3종 세트 ────────────────────────────
# 학습용으로 impulse / repeating / chain 을 나란히 놓는다.
setblock ~-8 ~ ~-8 minecraft:command_block[facing=up]{Command:"say 임펄스: 신호를 받을 때 1회 실행",CustomName:{text:"임펄스",color:"orange"}}
setblock ~-7 ~ ~-8 minecraft:repeating_command_block[facing=up]{Command:"particle minecraft:happy_villager ~ ~1 ~ 0.3 0.3 0.3 0 3",auto:0b,CustomName:{text:"리피팅 (auto=false)",color:"purple"}}
setblock ~-6 ~ ~-8 minecraft:chain_command_block[facing=up]{Command:"say 체인: 앞 블록이 성공하면 실행",auto:1b,CustomName:{text:"체인",color:"green"}}
setblock ~-8 ~1 ~-8 minecraft:oak_button[face=floor]

# ── 구조물 블록 실험대 ────────────────────────────────────
setblock ~8 ~ ~-8 minecraft:structure_block{mode:"SAVE",name:"study:my_build",showboundingbox:1b}
setblock ~7 ~ ~-8 minecraft:structure_block{mode:"LOAD",name:"study:my_build"}
setblock ~6 ~ ~-8 minecraft:jigsaw
# 저장 실습용 작은 건물
fill ~5 ~ ~-5 ~7 ~2 ~-3 minecraft:oak_planks hollow
setblock ~6 ~ ~-3 minecraft:oak_door[facing=south,half=lower]
setblock ~6 ~1 ~-3 minecraft:oak_door[facing=south,half=upper]

# ── 보관함 / 작업대 ───────────────────────────────────────
setblock ~-8 ~ ~8 minecraft:crafting_table
setblock ~-7 ~ ~8 minecraft:anvil
setblock ~-6 ~ ~8 minecraft:enchanting_table
setblock ~-5 ~ ~8 minecraft:smithing_table
setblock ~-4 ~ ~8 minecraft:chest{Items:[{Slot:0b,id:"minecraft:diamond",count:64},{Slot:1b,id:"minecraft:netherite_ingot",count:16},{Slot:2b,id:"minecraft:redstone",count:64},{Slot:3b,id:"minecraft:command_block",count:8},{Slot:4b,id:"minecraft:structure_block",count:4},{Slot:5b,id:"minecraft:barrier",count:64},{Slot:6b,id:"minecraft:light",count:64},{Slot:7b,id:"minecraft:debug_stick",count:1}]}

# ── 안내 표지판 ──────────────────────────────────────────
setblock ~ ~ ~-9 minecraft:oak_wall_sign[facing=south]{front_text:{messages:[{text:"STUDY ROOM",color:"gold",bold:true},{text:"학습 메뉴 열기",color:"dark_gray"},{text:"[클릭]",color:"blue","click_event":{"action":"run_command","command":"/function study:lesson/menu"}},{text:""}]}}

# ── 스폰 위치 ────────────────────────────────────────────
spawnpoint @s ~ ~ ~
tellraw @s [{"text":"[Study] ","color":"gold"},{"text":"학습실을 설치했다. 21x21 아레나 + 실험대 완성.","color":"white"}]
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1
