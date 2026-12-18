# study:rpg/level_up
# 레벨업 처리. 여러 레벨이 한 번에 올라갈 수 있게 스스로를 재귀 호출한다.

# 남은 경험치 계산 (초과분 이월)
scoreboard players operation @s study.exp -= @s study.expmax
scoreboard players add @s study.level 1
scoreboard players add @s study.points 3

# 다음 레벨 요구 경험치 = 이전 * 1.25 (정수 연산으로 근사: *5 /4)
scoreboard players set #five study.tmp 5
scoreboard players set #four study.tmp 4
scoreboard players operation @s study.expmax *= #five study.tmp
scoreboard players operation @s study.expmax /= #four study.tmp

# 최대 체력/마나 성장
scoreboard players add @s study.manamax 10
scoreboard players operation @s study.mana = @s study.manamax

# 최대 체력 = 20 + (레벨-1)*2  → 속성으로 반영
scoreboard players operation #hp study.tmp = @s study.level
scoreboard players remove #hp study.tmp 1
scoreboard players set #two study.tmp 2
scoreboard players operation #hp study.tmp *= #two study.tmp
scoreboard players add #hp study.tmp 20
# ★ 점수(int)를 속성(double)에 넣으려면 스토리지를 경유하고 매크로로 적용한다
execute store result storage study:tmp hp int 1 run scoreboard players get #hp study.tmp
function study:rpg/apply_max_health with storage study:tmp

# 이벤트 훅 실행 (함수 태그) — 다른 데이터팩이 여기에 끼어들 수 있다
function #study:on_level_up

# 아직도 경험치가 남아 넘치면 또 레벨업 (재귀)
execute if score @s study.exp >= @s study.expmax run function study:rpg/level_up
