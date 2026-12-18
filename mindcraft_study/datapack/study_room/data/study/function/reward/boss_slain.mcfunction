# study:reward/boss_slain
# 발전 과제(advancement)의 rewards.function 으로 호출된다.
# ★ 이 방식이 "누가 무엇을 했는지" 감지하는 가장 정확한 방법이다.
#   advancement 트리거 목록(자주 쓰는 것):
#     minecraft:player_killed_entity   누가 무엇을 죽였는지
#     minecraft:entity_killed_player   무엇이 누구를 죽였는지
#     minecraft:placed_block           블록 설치
#     minecraft:item_used_on_block     블록에 아이템 사용 (커스텀 블록 상호작용!)
#     minecraft:using_item             아이템 사용 중
#     minecraft:consume_item           먹기/마시기
#     minecraft:inventory_changed      인벤토리 변화
#     minecraft:location               특정 위치 도달
#     minecraft:tick                   매 틱 (조건과 함께 쓴다)
#   ※ 발전 과제는 한 번 달성하면 다시 안 걸린다.
#     반복 감지가 필요하면 함수 안에서 /advancement revoke 로 되돌린다.

give @s minecraft:netherite_sword[minecraft:item_name={text:"감시자의 심장검",color:"dark_purple",bold:true},minecraft:lore=[{text:"고대의 감시자를 처음 쓰러뜨린 자의 증표",color:"gray",italic:false}],minecraft:custom_data={is_study_item:true,study_id:"sword_watcher"},minecraft:attribute_modifiers=[{type:"minecraft:attack_damage",id:"study:watcher_dmg",amount:12,operation:"add_value",slot:"mainhand"},{type:"minecraft:max_health",id:"study:watcher_hp",amount:6,operation:"add_value",slot:"mainhand"}],minecraft:enchantments={levels:{"minecraft:sharpness":5,"minecraft:fire_aspect":2,"minecraft:looting":3}},minecraft:unbreakable={},minecraft:rarity="epic",minecraft:enchantment_glint_override=true]

tellraw @a [{"text":"[보상] ","color":"gold","bold":true},{"selector":"@s","color":"yellow"},{"text":" 가 감시자의 심장검을 획득했다!","color":"white","bold":false}]

# 반복 획득을 허용하려면 아래 줄의 주석을 풀어라 (발전 과제를 되돌린다)
# advancement revoke @s only study:boss_slain
