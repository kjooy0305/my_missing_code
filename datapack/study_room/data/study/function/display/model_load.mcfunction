# study:display/model_load
# ══════════════════════════════════════════════════════════
# BDEngine(Block Display Engine) 결과물을 데이터팩에 넣는 자리
#
# BDEngine 사용 흐름:
#   ① https://block.bdengine.app 에서 모델 제작
#   ② 좌측 상단 [Export] → [Datapack] 또는 [Command] 선택
#      · [Command]  = /summon 명령 한 줄. 짧으면 그대로 붙여넣기 (가장 쉬움)
#      · [Datapack] = zip 파일. 큰 모델은 명령이 32500자를 넘어 이걸 써야 한다
#   ③ Command 로 뽑았으면 그 한 줄을 이 파일에 붙여넣는다
#   ④ Datapack 으로 뽑았으면 그 데이터팩을 따로 넣고, 여기서 그 함수를 호출한다
#
# ★ BDEngine Export 옵션 중 반드시 확인할 것
#   · Scale        : 1.0 기준. 캐릭터라면 보통 1.0~1.5
#   · Tags         : 태그를 미리 붙여 두면 나중에 찾기 쉽다 (예: study.model)
#   · Y offset     : 발이 땅에 닿게 하려면 보통 0 또는 -0.5 조정
#   · Rideable/Ride: 몹에 태우려면 이 옵션 대신 데이터팩에서 ride 명령을 쓰는 게 안전
#
# ★ BDEngine 이 뽑아주는 것의 실체
#   최상위 item_display 1개(또는 block_display) + Passengers 로 자식들이 줄줄이 달린 구조.
#   즉 "엔티티 하나"가 아니라 "엔티티 뭉치"다. 그래서 kill 할 때 태그로 한 번에 지워야 한다.
# ══════════════════════════════════════════════════════════

# ── 여기에 BDEngine [Command] 결과를 붙여넣어라 ──────────────
# 예시 (실제 BDEngine 출력 형태를 축약한 것):
# summon block_display ~ ~ ~ {Tags:["study.model","study.entity"],transformation:[...],Passengers:[{id:"minecraft:block_display",...},...]}

# ── 붙여넣기 전에 동작을 확인할 수 있는 대체 모델 (수동 조립 예시) ──
# 부모 1개 + 자식 3개로 "떠 있는 수정 조각상"을 만든다.
summon minecraft:block_display ~ ~ ~ {Tags:["study.model","study.entity","study.anim"],block_state:{Name:"minecraft:amethyst_block"},transformation:{translation:[-0.5f,0f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15},Passengers:[{id:"minecraft:block_display",Tags:["study.model_part"],block_state:{Name:"minecraft:amethyst_cluster"},transformation:{translation:[0.2f,1f,0.2f],scale:[0.6f,1.2f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15}},{id:"minecraft:block_display",Tags:["study.model_part"],block_state:{Name:"minecraft:budding_amethyst"},transformation:{translation:[0.1f,2.1f,0.1f],scale:[0.8f,0.8f,0.8f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15}}]}

tellraw @s [{"text":"[모델] ","color":"aqua"},{"text":"모델을 소환했다. 지우려면 ","color":"white"},{"text":"/kill @e[tag=study.model]","color":"yellow","click_event":{"action":"suggest_command","command":"/kill @e[tag=study.model]"}}]
