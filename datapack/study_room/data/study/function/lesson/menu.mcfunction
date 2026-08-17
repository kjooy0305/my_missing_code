# study:lesson/menu
# 클릭 가능한 학습 메뉴. tellraw 의 click_event 가 데이터팩 UI의 기본이다.
#
# ★ 1.21.5 부터 clickEvent → click_event, hoverEvent → hover_event 로 이름이 바뀌었다.
#   구버전에서는 {"clickEvent":{"action":"run_command","value":"/..."}} 처럼 value 를 쓴다.
#   신버전은 {"click_event":{"action":"run_command","command":"/..."}} 로 command 를 쓴다.
#   26.2 에서 메뉴가 안 눌리면 이 부분을 구버전 표기로 바꿔 보라.

tellraw @s [{"text":"\n"},{"text":"╔══════════════════════════════════╗\n","color":"dark_gray"},{"text":"     STUDY ROOM — 학습 메뉴\n","color":"gold","bold":true},{"text":"╚══════════════════════════════════╝","color":"dark_gray","bold":false}]

tellraw @s [{"text":" 1 ","color":"dark_gray"},{"text":"[명령어 기초]","color":"aqua","click_event":{"action":"run_command","command":"/function study:lesson/l01_basics"},"hover_event":{"action":"show_text","value":"gamemode, tp, give, 셀렉터"}},{"text":"   게임모드·좌표·셀렉터","color":"gray"}]
tellraw @s [{"text":" 2 ","color":"dark_gray"},{"text":"[셀렉터 심화]","color":"aqua","click_event":{"action":"run_command","command":"/function study:lesson/l02_selectors"}},{"text":"   @a @e @p @r @s 와 인수","color":"gray"}]
tellraw @s [{"text":" 3 ","color":"dark_gray"},{"text":"[커맨드 블록]","color":"aqua","click_event":{"action":"run_command","command":"/function study:lesson/l03_commandblock"}},{"text":"   4종·모드·체인 연결","color":"gray"}]
tellraw @s [{"text":" 4 ","color":"dark_gray"},{"text":"[구조물 블록]","color":"aqua","click_event":{"action":"run_command","command":"/function study:lesson/l04_structure"}},{"text":"   저장·불러오기·지그소","color":"gray"}]
tellraw @s [{"text":" 5 ","color":"dark_gray"},{"text":"[커스텀 아이템]","color":"green","click_event":{"action":"run_command","command":"/function study:lesson/l05_items"}},{"text":"   컴포넌트·우클릭 감지","color":"gray"}]
tellraw @s [{"text":" 6 ","color":"dark_gray"},{"text":"[디스플레이 엔티티]","color":"green","click_event":{"action":"run_command","command":"/function study:lesson/l06_display"}},{"text":"   BDEngine 모델·애니메이션","color":"gray"}]
tellraw @s [{"text":" 7 ","color":"dark_gray"},{"text":"[커스텀 몹·보스]","color":"red","click_event":{"action":"run_command","command":"/function study:lesson/l07_mobs"}},{"text":"   페이즈·스킬·드롭","color":"gray"}]
tellraw @s [{"text":" 8 ","color":"dark_gray"},{"text":"[월드 생성·바이옴]","color":"light_purple","click_event":{"action":"run_command","command":"/function study:lesson/l08_worldgen"}},{"text":"   커스텀 차원·지형 규칙 파괴","color":"gray"}]

tellraw @s [{"text":"────────────────────────────────────","color":"dark_gray"}]
tellraw @s [{"text":" ⚡ ","color":"yellow"},{"text":"[아이템 전부 받기]","color":"yellow","click_event":{"action":"run_command","command":"/function study:item/give_all"}},{"text":"  "},{"text":"[학습실 설치]","color":"gold","click_event":{"action":"run_command","command":"/function study:util/room_setup"}}]
tellraw @s [{"text":" 🧪 ","color":"aqua"},{"text":"[NPC 배치]","color":"aqua","click_event":{"action":"run_command","command":"/function study:display/npc_spawn"}},{"text":"  "},{"text":"[모델 소환]","color":"aqua","click_event":{"action":"run_command","command":"/function study:display/model_load"}},{"text":"  "},{"text":"[보스 소환]","color":"red","click_event":{"action":"run_command","command":"/function study:mob/summon_boss"}}]
tellraw @s [{"text":" ⚙ ","color":"gray"},{"text":"[정리(엔티티 전부 제거)]","color":"gray","click_event":{"action":"run_command","command":"/function study:util/cleanup"}},{"text":"  "},{"text":"[제거(uninstall)]","color":"dark_red","click_event":{"action":"run_command","command":"/function study:core/uninstall"}}]
tellraw @s [{"text":"\n"}]
