# study:display/npc_talk
# NPC 대화. @s = interaction 엔티티.
#
# ★ 클릭 기록은 반드시 지워야 한다(data remove). 안 지우면 계속 대화가 반복된다.
#   interaction  = 우클릭(사용) 기록
#   attack       = 좌클릭(공격) 기록

# 클릭한 플레이어를 대상으로 대화 출력
# 가장 가까운 플레이어를 화자로 잡는다 (정확히는 interaction.player 의 UUID 를 써야 하지만
#  단일 플레이어 환경에서는 @p 로 충분하다)
execute at @s run tellraw @p [{"text":"","color":"white"},{"text":"연구원 하늘: ","color":"yellow","bold":true},{"text":"어서 와. 여기가 학습실이야.\n","color":"white","bold":false},{"text":"  ▸ ","color":"dark_gray"},{"text":"[커스텀 아이템 받기]","color":"aqua","click_event":{"action":"run_command","command":"/function study:item/give_all"},"hover_event":{"action":"show_text","value":"지팡이·검·안내서를 받는다"}},{"text":"\n  ▸ ","color":"dark_gray"},{"text":"[학습 메뉴]","color":"green","click_event":{"action":"run_command","command":"/function study:lesson/menu"}},{"text":"\n  ▸ ","color":"dark_gray"},{"text":"[보스 소환]","color":"red","click_event":{"action":"run_command","command":"/function study:mob/summon_boss"},"hover_event":{"action":"show_text","value":"준비됐다면 눌러라"}}]

execute at @s run playsound minecraft:entity.villager.trade neutral @p ~ ~ ~ 1 1.2

# 클릭 기록 삭제 (필수!)
data remove entity @s interaction
data remove entity @s attack
