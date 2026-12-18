# study:mob/summon_boss
# ══════════════════════════════════════════════════════════
# 커스텀 보스 소환 — MythicMobs 를 데이터팩으로 대체하는 핵심 패턴
#
# 구조 (ModelEngine 이 하는 일과 동일한 원리):
#   ① 바닐라 몹(좀비)  = 히트박스 + AI + 체력 담당. invisible 로 안 보이게 한다.
#   ② item_display     = 실제로 보이는 모델. ①에 탑승(ride)시켜 따라다니게 한다.
#   ③ text_display     = 이름표/체력 표시. ①에 탑승.
#   ④ tick 함수         = 스킬·페이즈·타이머 = MythicMobs 의 Skills 섹션에 해당
#   ⑤ loot_table       = 드롭 = MythicMobs 의 Drops 섹션에 해당
#
# ★★ 버전 주의 (26.2 에서 오류가 나면 여기를 본다) ★★
#   1.21.5 이상 (이 파일이 쓰는 방식):
#     attributes:[{id:"minecraft:max_health",base:400}]
#     equipment:{head:{id:"minecraft:netherite_helmet"}}
#     CustomName:{text:"이름",color:"red"}
#   1.21.4 이하 (구버전):
#     Attributes:[{Name:"minecraft:generic.max_health",Base:400}]
#     ArmorItems:[{발},{다리},{몸통},{머리}]  /  HandItems:[{주손},{보조손}]
#     CustomName:'{"text":"이름","color":"red"}'
# ══════════════════════════════════════════════════════════

# 이미 보스가 있으면 중복 소환 방지
execute if entity @e[tag=study.boss] run return run tellraw @s [{"text":"이미 보스가 소환되어 있다.","color":"red"}]

# ── ① 본체 (보이지 않는 좀비) ──────────────────────────────
summon minecraft:zombie ~ ~ ~ {Tags:["study.boss","study.entity"],CustomName:{text:"고대의 감시자",color:"dark_red",bold:true},CustomNameVisible:0b,PersistenceRequired:1b,IsBaby:0b,CanBreakDoors:0b,Silent:0b,Health:400f,attributes:[{id:"minecraft:max_health",base:400},{id:"minecraft:attack_damage",base:14},{id:"minecraft:movement_speed",base:0.26},{id:"minecraft:knockback_resistance",base:0.9},{id:"minecraft:follow_range",base:48},{id:"minecraft:armor",base:8}],active_effects:[{id:"minecraft:invisibility",amplifier:0b,duration:-1,show_particles:0b,ambient:1b}],equipment:{mainhand:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:sharpness":2}}}}},DeathLootTable:"study:boss/study_boss"}

# ── ② 보이는 모델 (BDEngine 결과물을 여기에 끼워 넣는다) ──────
# 지금은 임시로 마그마 큐브 머리 블록을 회전시켜 쓴다.
# BDEngine 모델로 바꾸는 방법: docs/09-마스터-BDEngine연동.md 참고
summon minecraft:item_display ~ ~ ~ {Tags:["study.boss_model","study.entity","study.anim"],item:{id:"minecraft:netherite_block",count:1},item_display:"head",transformation:{translation:[0f,1.4f,0f],scale:[1.4f,1.4f,1.4f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15},view_range:4.0f}

# ── ③ 이름표 ─────────────────────────────────────────────
summon minecraft:text_display ~ ~ ~ {Tags:["study.boss_name","study.entity"],text:{text:"고대의 감시자",color:"dark_red",bold:true},billboard:"center",see_through:1b,background:1073741824,transformation:{translation:[0f,2.6f,0f],scale:[1.1f,1.1f,1.1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},view_range:5.0f}

# ── 탑승 처리 ─────────────────────────────────────────────
# ride <탑승자> mount <탈것>. 이렇게 하면 본체가 움직일 때 모델이 자동으로 따라온다.
ride @e[tag=study.boss_model,limit=1,sort=nearest] mount @e[tag=study.boss,limit=1,sort=nearest]
ride @e[tag=study.boss_name,limit=1,sort=nearest] mount @e[tag=study.boss,limit=1,sort=nearest]

# ── 상태 초기화 ───────────────────────────────────────────
scoreboard players set #boss_phase study.phase 1
scoreboard players set #boss_timer study.timer 0

bossbar set study:boss name [{"text":"고대의 감시자","color":"dark_red","bold":true}]
bossbar set study:boss max 400
bossbar set study:boss value 400
bossbar set study:boss color red
bossbar set study:boss visible true
bossbar set study:boss players @a

# ── 등장 연출 ─────────────────────────────────────────────
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 3 0.6
particle minecraft:soul ~ ~1 ~ 1 1.5 1 0.1 200 normal @a
particle minecraft:explosion ~ ~1 ~ 0 0 0 0 1 force @a
title @a title [{"text":"고대의 감시자","color":"dark_red","bold":true}]
title @a subtitle [{"text":"깨어났다","color":"gray"}]
