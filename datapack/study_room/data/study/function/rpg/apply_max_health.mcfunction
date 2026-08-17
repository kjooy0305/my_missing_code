# study:rpg/apply_max_health
# 매크로로 최대 체력 속성을 설정한다.
# 호출: function study:rpg/apply_max_health with storage study:tmp   (스토리지에 hp 가 있어야 함)
$attribute @s minecraft:max_health base set $(hp)
# 체력을 최대치로 채워준다 (최대치를 올려도 현재 체력은 자동으로 안 오른다)
$effect give @s minecraft:instant_health 1 4 true
