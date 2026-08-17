# 12. RPG 시스템 — 마스터

이 문서는 앞의 기법들을 **하나의 시스템으로 조합**하는 방법입니다.
이 저장소의 `rpg/` 폴더가 실제 구현입니다.

---

## 1. 설계 — 무엇을 점수로 둘 것인가

```
study.level     레벨
study.exp       현재 경험치
study.expmax    다음 레벨 요구량
study.mana      현재 마나
study.manamax   최대 마나
study.class     직업 (0=미선택, 1=전사, 2=궁수, 3=마법사)
study.str       힘   → 공격력
study.dex       민첩 → 이동속도
study.int       지능 → 최대 마나·마나 재생
study.points    미사용 스탯 포인트
study.cd1~3     스킬 쿨다운
```

**원칙**: 점수는 **정수 상태값**만 담고, 실제 게임 효과는 **속성(attribute)에 반영**합니다.

```
점수(str) → 계산 → 스토리지 → 매크로 → attribute
```

이렇게 하면 점수를 바꾸는 것만으로 능력치가 실시간 반영됩니다.

---

## 2. 플레이어 초기화

### 신규 감지

```mcfunction
# tick_slow (1초마다)
execute as @a unless score @s study.level matches -2147483648.. run function study:rpg/init_player
```

`unless score ... matches -2147483648..` = **"점수가 존재하지 않음"** 판정.
int 전체 범위에 안 걸리면 아직 설정되지 않은 것입니다. 표준 관용구입니다.

### 초기화 함수

```mcfunction
scoreboard players set @s study.level 1
scoreboard players set @s study.exp 0
scoreboard players set @s study.expmax 100
scoreboard players set @s study.mana 50
scoreboard players set @s study.manamax 50
scoreboard players set @s study.str 5
scoreboard players set @s study.dex 5
scoreboard players set @s study.int 5
scoreboard players set @s study.points 0
tag @s add study.initialized

attribute @s minecraft:max_health base set 20
attribute @s minecraft:attack_damage base set 1

# 직업 선택 메뉴 표시
tellraw @s [...]
```

`tag @s add study.initialized` 를 붙여 두면 이후 `@a[tag=study.initialized]` 로
"준비된 플레이어"만 대상으로 삼을 수 있습니다.

---

## 3. 경험치와 레벨업

### 경험치 획득 — 매크로로 유연하게

```mcfunction
# study:rpg/add_exp_macro.mcfunction
$scoreboard players add @s study.exp $(amount)
$tellraw @s [{"text":"+ ","color":"green"},{"text":"$(amount)","color":"green","bold":true},{"text":" 경험치","color":"dark_green","bold":false}]
function study:rpg/add_exp
```

호출:
```mcfunction
function study:rpg/add_exp_macro {amount:50}
```

### 몹을 죽였을 때 자동 획득

발전 과제 트리거를 씁니다.

`data/study/advancement/kill_hostile.json` (이 저장소에 실제로 있는 파일)

```json
{
  "criteria": {
    "kill": {
      "trigger": "minecraft:player_killed_entity",
      "conditions": { "entity": { "type": "#study:targets" } }
    }
  },
  "rewards": { "function": "study:rpg/exp_from_kill" }
}
```

```mcfunction
# study:rpg/exp_from_kill.mcfunction
function study:rpg/add_exp_macro {amount:15}
advancement revoke @s only study:kill_hostile     # 반복 획득을 위해 되돌린다
```

몹 종류별로 다른 경험치를 주려면 발전 과제를 여러 개 만들고
각각 다른 `amount` 를 넘기는 보상 함수를 연결하세요.

**`advancement revoke` 가 핵심입니다.** 안 하면 한 번만 작동합니다.

몹 종류별로 다른 경험치를 주려면 발전 과제를 여러 개 만듭니다.

### 레벨업 — 여러 레벨 한 번에

```mcfunction
# study:rpg/level_up.mcfunction
scoreboard players operation @s study.exp -= @s study.expmax    # 초과분 이월
scoreboard players add @s study.level 1
scoreboard players add @s study.points 3

# 다음 요구량 = 이전 × 1.25 (정수 연산으로: ×5 ÷4)
scoreboard players operation @s study.expmax *= #five study.tmp
scoreboard players operation @s study.expmax /= #four study.tmp

# 최대 마나·체력 성장
scoreboard players add @s study.manamax 10
scoreboard players operation @s study.mana = @s study.manamax

# 최대 체력 = 20 + (레벨-1)×2
scoreboard players operation #hp study.tmp = @s study.level
scoreboard players remove #hp study.tmp 1
scoreboard players operation #hp study.tmp *= #two study.tmp
scoreboard players add #hp study.tmp 20
execute store result storage study:tmp hp int 1 run scoreboard players get #hp study.tmp
function study:rpg/apply_max_health with storage study:tmp

# 이벤트 훅 (다른 데이터팩이 끼어들 수 있다)
function #study:on_level_up

# 아직 넘치면 또 레벨업 (재귀)
execute if score @s study.exp >= @s study.expmax run function study:rpg/level_up
```

**재귀가 핵심**입니다. 보스에서 1000 경험치를 한 번에 받으면 3~4레벨이 한꺼번에 올라야 합니다.

### 최대 체력 적용 — 매크로

```mcfunction
# study:rpg/apply_max_health.mcfunction
$attribute @s minecraft:max_health base set $(hp)
$effect give @s minecraft:instant_health 1 4 true
```

**최대 체력을 올려도 현재 체력은 자동으로 안 오릅니다.**
`instant_health` 로 채워 주는 게 관용구입니다.

---

## 4. 마나 시스템

### 재생

```mcfunction
# study:rpg/mana_regen.mcfunction (1초마다)
scoreboard players operation #regen study.tmp = @s study.int
scoreboard players operation #regen study.tmp /= #two study.tmp
execute if score #regen study.tmp matches ..0 run scoreboard players set #regen study.tmp 1

scoreboard players operation @s study.mana += #regen study.tmp

# 상한 클램프
execute if score @s study.mana > @s study.manamax run scoreboard players operation @s study.mana = @s study.manamax
```

### 소모와 검사

```mcfunction
# 스킬 함수 맨 앞에서
execute unless score @s study.mana matches 15.. run function study:item/fail/mana
execute unless score @s study.mana matches 15.. run return 0
scoreboard players remove @s study.mana 15
```

**실패했을 때 돌려주는 것도 중요합니다.**

```mcfunction
# study:item/fail/blocked.mcfunction — 이동 실패 시
scoreboard players add @s study.mana 25
scoreboard players set @s study.cd3 0
```

---

## 5. 스탯 → 능력치 반영

### 힘 → 공격력

```mcfunction
# study:rpg/spend_str.mcfunction
execute unless score @s study.points matches 1.. run return run title @s actionbar {"text":"스탯 포인트가 없다","color":"red"}
scoreboard players remove @s study.points 1
scoreboard players add @s study.str 1

# 공격력 = 힘 / 3
scoreboard players operation #v study.tmp = @s study.str
scoreboard players operation #v study.tmp /= #three study.tmp
execute store result storage study:tmp val int 1 run scoreboard players get #v study.tmp
function study:rpg/apply_attack with storage study:tmp
```

### 민첩 → 이동속도 (소수!)

```mcfunction
# 민첩 1당 +0.002. 배율로 소수를 만든다
execute store result storage study:tmp speed double 0.002 run scoreboard players get #dex study.tmp
function study:rpg/apply_speed with storage study:tmp
```

```mcfunction
# study:rpg/apply_speed.mcfunction
$attribute @s minecraft:movement_speed base set $(speed)
```

> `store result ... double 0.002` 가 **데이터팩에서 소수를 만드는 유일한 방법**입니다.
> 점수 `12` × `0.002` = `0.024`

기본 이동속도는 `0.1` 입니다. 민첩 50이면 `0.1` 이 되어 원래와 같아지므로,
계산에 기본값을 미리 더해 두거나 `add_multiplied_base` 수정자를 쓰세요.

---

## 6. 직업 시스템

```mcfunction
# study:rpg/class_warrior.mcfunction
execute if score @s study.class matches 1.. run return 0    # 중복 선택 방지
scoreboard players set @s study.class 1
scoreboard players set @s study.str 12
scoreboard players set @s study.dex 6
scoreboard players set @s study.int 3
scoreboard players set @s study.manamax 30
scoreboard players operation @s study.mana = @s study.manamax
attribute @s minecraft:max_health base set 30
attribute @s minecraft:knockback_resistance base set 0.2
effect give @s minecraft:instant_health 1 10 true
```

### 직업 선택 UI

```mcfunction
tellraw @s [{"text":" 직업을 선택하세요: ","color":"gray"},{"text":"[전사]","color":"red","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_warrior"}},{"text":" "},{"text":"[궁수]","color":"green","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_archer"}},{"text":" "},{"text":"[마법사]","color":"aqua","bold":true,"click_event":{"action":"run_command","command":"/function study:rpg/class_mage"}}]
```

> **멀티플레이 주의**: `/function` 은 권한 레벨 2가 필요해서 일반 플레이어가 못 씁니다.
> `scoreboard objectives add study.menu trigger` + `/trigger study.menu set 1` 로 바꾸세요.
> ```mcfunction
> scoreboard players enable @a study.menu
> tellraw @s [{"text":"[전사]","click_event":{"action":"run_command","command":"/trigger study.menu set 1"}}]
> # tick 에서
> execute as @a[scores={study.menu=1}] run function study:rpg/class_warrior
> scoreboard players set @a study.menu 0
> scoreboard players enable @a study.menu
> ```

---

## 7. 스킬 시스템

### 발동 방법 4가지

| 방법 | 구현 | 장점 |
|---|---|---|
| 아이템 우클릭 | `minecraft.used` 통계 | 가장 확실. 지팡이·부적 |
| 웅크리기 + 점프 | `sneak_time` + `jump` 통계 | 아이템 없이 발동 |
| 특정 아이템 들고 웅크리기 | predicate + nbt | 조합 스킬 |
| 채팅 메뉴 클릭 | `trigger` 목표 | 스킬 목록 UI |

### 조합 스킬 예 — 웅크리며 점프하면 돌진

```mcfunction
# tick 에서
execute as @a[scores={study.jump=1..}] at @s if predicate study:is_sneaking run function study:rpg/skill_dash
scoreboard players set @a study.jump 0
```

`data/study/predicate/is_sneaking.json`
```json
{
  "condition": "minecraft:entity_properties",
  "entity": "this",
  "predicate": { "flags": { "is_sneaking": true } }
}
```

```mcfunction
# study:rpg/skill_dash.mcfunction
execute if score @s study.cd2 matches 1.. run return 0
execute unless score @s study.mana matches 20.. run return run function study:item/fail/mana
scoreboard players remove @s study.mana 20
scoreboard players set @s study.cd2 60

# 바라보는 방향으로 순간 이동 (벽 검사 포함)
execute positioned ^ ^ ^4 if block ~ ~ ~ #study:passable run tp @s ~ ~ ~
particle minecraft:cloud ~ ~0.5 ~ 0.3 0.3 0.3 0.1 40 normal @a
playsound minecraft:entity.breeze_wind_charge.burst player @a ~ ~ ~ 1 1.2
```

### 스킬 쿨다운 표시

플레이어에게 쿨다운을 보여주는 게 중요합니다.

```mcfunction
# HUD 에 포함
title @s actionbar [{"text":"돌진 ","color":"gray"},{"score":{"name":"@s","objective":"study.cd2"},"color":"yellow"}]
```

또는 아이템의 `use_cooldown` 컴포넌트를 쓰면 **바닐라 쿨다운 UI**가 표시됩니다.
가장 깔끔한 방법입니다.

```mcfunction
give @s carrot_on_a_stick[minecraft:use_cooldown={seconds:3.0}]
```

---

## 8. HUD

```mcfunction
# study:rpg/hud.mcfunction — 4틱마다 호출
execute if score #hud_enabled study.sys matches 0 run return 0

execute as @a[tag=study.initialized] run title @s actionbar [
  {"text":"Lv.","color":"gold"},
  {"score":{"name":"@s","objective":"study.level"},"color":"yellow","bold":true},
  {"text":"  ✦ ","color":"blue"},
  {"score":{"name":"@s","objective":"study.mana"},"color":"aqua"},
  {"text":"/","color":"dark_gray"},
  {"score":{"name":"@s","objective":"study.manamax"},"color":"blue"},
  {"text":"  ✧ ","color":"dark_green"},
  {"score":{"name":"@s","objective":"study.exp"},"color":"green"},
  {"text":"/","color":"dark_gray"},
  {"score":{"name":"@s","objective":"study.expmax"},"color":"dark_green"}
]
```

### 갱신 빈도

| 빈도 | 평가 |
|---|---|
| 매 틱 (20/s) | 낭비. 액션바는 그렇게 빨리 안 바뀐다 |
| **4틱 (5/s)** | **권장.** 반응이 즉각적으로 느껴진다 |
| 20틱 (1/s) | 느리게 느껴진다 |

```mcfunction
execute if score #tick study.sys matches 0 run function study:rpg/hud
execute if score #tick study.sys matches 4 run function study:rpg/hud
execute if score #tick study.sys matches 8 run function study:rpg/hud
execute if score #tick study.sys matches 12 run function study:rpg/hud
execute if score #tick study.sys matches 16 run function study:rpg/hud
```

### HUD 를 켜고 끌 수 있게

```mcfunction
scoreboard players add #hud_enabled study.sys 0
execute if score #hud_enabled study.sys matches 0 run return 0
```

플레이어가 끌 수 있게 만드는 배려가 완성도를 만듭니다.

---

## 9. NPC 와 퀘스트

### NPC — [09 BDEngine 연동](09-마스터-BDEngine연동.md) 참고

핵심은 `interaction` 엔티티입니다.

```mcfunction
summon minecraft:interaction ~ ~ ~ {Tags:["study.npc_hit"],width:1.0f,height:2.0f,response:1b}
```

```mcfunction
# tick 에서
execute as @e[type=interaction,tag=study.npc_hit] if data entity @s interaction run function study:display/npc_talk
# npc_talk 안에서 반드시
data remove entity @s interaction
```

### 퀘스트 구조

퀘스트는 **상태 머신**입니다.

```
study.quest1 = 0  아직 안 받음
             = 1  진행 중
             = 2  목표 달성, 보상 미수령
             = 3  완료
```

```mcfunction
# NPC 대화가 상태에 따라 달라진다
execute if score @s study.quest1 matches 0 run function study:quest/q1_offer
execute if score @s study.quest1 matches 1 run function study:quest/q1_progress
execute if score @s study.quest1 matches 2 run function study:quest/q1_reward
execute if score @s study.quest1 matches 3 run function study:quest/q1_done
```

### 진행도 카운트

```mcfunction
# 좀비 10마리 잡기 퀘스트
# study.quest1_kills 를 통계로 만들거나, 발전 과제로 세어 올린다
execute if score @s study.quest1 matches 1 if score @s study.quest1_kills matches 10.. run scoreboard players set @s study.quest1 2
```

목표 안내는 액션바나 사이드바로:
```mcfunction
execute as @a[scores={study.quest1=1}] run title @s actionbar [{"text":"[퀘스트] 좀비 ","color":"yellow"},{"score":{"name":"@s","objective":"study.quest1_kills"},"color":"white"},{"text":"/10","color":"gray"}]
```

### 아이템 수집 퀘스트

```mcfunction
# 다이아 5개를 가지고 있는지 검사
execute if entity @s[nbt={Inventory:[{id:"minecraft:diamond",count:5b}]}] run ...
# 더 정확하게: clear 의 성공 카운트를 이용
execute store result score #has study.tmp run clear @s minecraft:diamond 0
execute if score #has study.tmp matches 5.. run function study:quest/q1_turn_in
```

`clear <대상> <아이템> 0` 은 **개수를 세기만 하고 지우지 않습니다.** 유용한 관용구입니다.

---

## 10. 저장과 초기화

### 점수는 자동 저장됩니다

스코어보드는 월드 파일(`data/scoreboard.dat`)에 저장되므로 별도 처리가 필요 없습니다.

### 죽었을 때

```mcfunction
# 죽으면 마나 초기화, 경험치 일부 손실
execute as @a[scores={study.deaths=1..}] run function study:rpg/on_death
```

```mcfunction
# study:rpg/on_death.mcfunction
scoreboard players set @s study.deaths 0
scoreboard players operation @s study.mana = @s study.manamax

# 경험치 10% 손실
scoreboard players operation #loss study.tmp = @s study.exp
scoreboard players operation #loss study.tmp /= #ten study.sys
scoreboard players operation @s study.exp -= #loss study.tmp
execute if score @s study.exp matches ..-1 run scoreboard players set @s study.exp 0

tellraw @s [{"text":"사망 — 경험치를 일부 잃었다","color":"red"}]
```

`deathCount` 목표를 쓰면 사망을 자동 감지할 수 있습니다.

### 리셋 기능 제공

```mcfunction
# study:rpg/reset.mcfunction
scoreboard players reset @s study.level
scoreboard players reset @s study.exp
# ... 나머지도
tag @s remove study.initialized
attribute @s minecraft:max_health base set 20
attribute @s minecraft:movement_speed base set 0.1
attribute @s minecraft:attack_damage base set 1
tellraw @s {"text":"캐릭터를 초기화했다","color":"yellow"}
```

**속성도 함께 되돌려야 합니다.** 점수만 지우면 능력치가 남습니다.

---

## 11. 성능 체크리스트

- [ ] `as @a` 를 쓰는 함수가 몇 개인가? (플레이어 수만큼 배가 된다)
- [ ] HUD 는 4틱마다인가?
- [ ] 마나 재생은 1초마다인가? (매 틱 필요 없다)
- [ ] 쿨다운 감소에 `scores={study.cd1=1..}` 필터가 있는가?
- [ ] 신규 감지는 `tick_slow` 에 있는가? (매 틱 검사할 필요 없다)
- [ ] 매크로를 매 틱 수천 번 호출하지 않는가?

---

## 12. 실습

```mcfunction
/function study:lesson/menu          # 메뉴
/function study:rpg/class_mage       # 직업 선택
/function study:rpg/add_exp_macro {amount:500}   # 경험치 강제 획득 (레벨업 확인)
/function study:rpg/spend_str        # 스탯 올리기
/function study:mob/summon_boss      # 보스로 실전 테스트
```

`/scoreboard objectives setdisplay sidebar study.level` 로 사이드바에 띄워 놓고
값 변화를 관찰하면 이해가 빠릅니다.

---

## 13. 다음 단계

- [13 실전 스터디룸 구축](13-실전-스터디룸구축.md) — 이 시스템을 맵에 얹기
- [14 MythicCraft 대조표](14-MythicCraft대조표.md)
