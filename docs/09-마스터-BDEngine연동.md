# 09. BDEngine 연동 — 마스터

## 1. BDEngine 이 무엇인가

**block.bdengine.app** — 브라우저에서 돌아가는 무료 도구입니다. 설치 불필요.

블록·아이템·머리를 쌓아 **디스플레이 엔티티 모델**을 만들고, 그 결과를
`/summon` 명령이나 데이터팩으로 뽑아 줍니다.

즉 **"블록으로 만든 3D 조형물"** 을 데이터팩에 넣는 도구입니다.
캐릭터·기계·건축 장식·간판·무기 오브젝트 등을 만들 수 있습니다.

> 이름이 비슷한 것들: **BDEngine**(웹, 블록 디스플레이) ↔ **Blockbench**(모델링, 리소스팩용)
> ↔ **ModelEngine**(서버 플러그인, 유료). 이 문서는 BDEngine 을 다룹니다.

---

## 2. 디스플레이 엔티티 기초 — 먼저 이걸 알아야 한다

BDEngine 이 만들어 주는 것의 실체입니다.

### 3종류

| 엔티티 | 표시하는 것 |
|---|---|
| `block_display` | 블록 모양 |
| `item_display` | 아이템 모양 (리소스팩 커스텀 모델과 조합 가능) |
| `text_display` | 글자 |

**충돌 없음, 물리 없음, 렌더링 전용.** 방어구 거치대보다 훨씬 가볍습니다.

### transformation — 4개 값

```mcfunction
transformation:{
  translation:[0f,1.4f,0f],        # 위치 이동
  scale:[1.4f,1.4f,1.4f],          # 크기 (음수를 넣으면 뒤집힌다)
  left_rotation:[0f,0f,0f,1f],     # 회전 (쿼터니언)
  right_rotation:[0f,0f,0f,1f]     # 크기 적용 후 2차 회전
}
```

> **회전 없음은 `[0f,0f,0f,1f]` 입니다.** `w` 가 1이어야 합니다.
> `[0f,0f,0f,0f]` 로 두면 **모델이 사라집니다.** 가장 흔한 실수입니다.

쿼터니언이 어려우면 **축-각 표기**를 쓸 수 있습니다:
```mcfunction
left_rotation:{axis:[0f,1f,0f],angle:1.5708f}    # Y축 90도(라디안)
```

### 그 외 주요 NBT

| 항목 | 설명 |
|---|---|
| `brightness:{block:15,sky:15}` | **어두운 곳에서도 밝게.** 거의 필수 |
| `billboard` | `fixed`/`vertical`/`horizontal`/`center` — 항상 카메라를 향함 |
| `view_range` | 보이는 거리 배수 (기본 1.0). 작게 하면 성능↑ |
| `glow_color_override` | 발광 외곽선 색 (`Glowing:1b` 와 함께) |
| `shadow_radius`, `shadow_strength` | 그림자 |
| `width`, `height` | 컬링 박스 (0이면 컬링 안 함) |
| `interpolation_duration` | **보간 시간 — 애니메이션의 핵심** |
| `start_interpolation` | 보간 시작 시점 (0 = 지금) |
| `teleport_duration` | 이동 보간 |
| `item_display` | `none`/`thirdperson_lefthand`/`head`/`gui`/`ground`/`fixed` 등 |
| `text`, `line_width`, `background`, `alignment`, `see_through` | text_display 전용 |

---

## 3. BDEngine 사용 흐름

### ① 모델 만들기

1. **block.bdengine.app** 접속
2. 왼쪽 패널에서 블록을 검색해 드래그
3. 이동/회전/크기 조절 (기즈모 또는 우측 수치 입력)
4. 그룹으로 묶어 계층 구조 만들기 (팔·다리 같은 부위별로 묶으면 나중에 애니메이션이 쉽다)

**팁**
- 좌표를 **0.5 단위**로 맞추면 블록 격자에 정렬됩니다
- 그룹 이름을 의미 있게 지으세요 (`head`, `arm_left`) — 나중에 태그로 찾을 때 씁니다
- 대칭 형태는 한쪽만 만들고 복제 후 X축 미러

### ② 내보내기 — 두 가지 방법

**[Export] → [Command]**

- `/summon` 명령 한 줄이 클립보드로 복사됩니다
- 짧은 모델(블록 수십 개)에 적합
- **32500자를 넘으면 커맨드 블록에 못 넣습니다** (채팅은 256자 제한이라 더 짧음)

**[Export] → [Datapack]**

- zip 파일이 다운로드됩니다
- 큰 모델은 이걸 써야 합니다
- 안에 `.mcfunction` 이 들어 있고, 여러 부분으로 나눠 소환합니다

### ③ 내보내기 옵션 확인

| 옵션 | 권장 |
|---|---|
| **Scale** | 1.0 기준. 캐릭터는 1.0~1.5 |
| **Y offset** | 발이 땅에 닿게. 보통 0 또는 -0.5 조정 |
| **Tags** | 미리 태그를 넣어 두면 관리가 쉽다 (`study.model`) |
| **Rideable** | 몹에 태울 계획이면 끄고, 데이터팩에서 `ride` 명령을 쓰는 게 안전 |
| **Air blocks** | 공기 블록 제외 (용량 절약) |

---

## 4. 데이터팩에 넣기 — 이 저장소의 도구 사용

BDEngine 의 Command 출력을 그냥 붙여넣으면 **세 가지 문제**가 있습니다:

1. 32500자 제한
2. **태그가 없어서 나중에 지울 수 없다** → 모델 조각이 월드에 영구 잔류
3. **부모를 kill 해도 자식(Passengers)이 살아남는다**

이 저장소의 도구가 세 문제를 전부 해결합니다.

```bash
# BDEngine Command 출력을 파일로 저장한 뒤
python3 tools/bdengine_import.py my_dragon.txt --name dragon

# 또는 직접 붙여넣기 (Ctrl+D 로 입력 종료)
python3 tools/bdengine_import.py --stdin --name dragon

# 소환 좌표를 조정하고 싶으면
python3 tools/bdengine_import.py my_dragon.txt --name dragon --offset "~ ~1 ~"
```

생성되는 것:

```
datapack/study_room/data/study/function/display/models/dragon.mcfunction         소환
datapack/study_room/data/study/function/display/models/dragon_remove.mcfunction   제거
```

게임에서:
```mcfunction
/reload
/function study:display/models/dragon
/function study:display/models/dragon_remove
```

### 이 도구가 하는 일

- 루트와 **모든 중첩 Passengers 에 태그를 주입**합니다
  (`study.entity`, `study.model`, `study.model.<이름>`)
- 기존 태그가 있으면 **보존하며 합칩니다**
- SNBT 문자열 안의 중괄호를 훼손하지 않습니다 (문자열·이스케이프 인식)
- 명령 길이를 계산해 **32500자 초과를 경고**합니다
- 짝이 맞는 제거 함수를 함께 만듭니다

### Datapack 으로 내보낸 경우

zip 안의 `data/<ns>/function/` 내용을 자기 데이터팩에 복사하고,
그쪽 함수를 호출하면 됩니다.

```mcfunction
# study:display/models/dragon.mcfunction
function bdengine_export:summon_dragon
# 소환된 것들에 태그 붙이기 (BDEngine 이 태그를 안 넣었다면)
tag @e[type=block_display,distance=..3,tag=] add study.model.dragon
tag @e[type=item_display,distance=..3,tag=] add study.model.dragon
```

`tag=` (빈 값)는 "아무 태그도 없는 것"을 의미하므로, 방금 소환된 것만 잡힙니다.
다만 부정확할 수 있으니 BDEngine Export 옵션에서 **Tags 를 미리 넣는 게 최선**입니다.

---

## 5. 몹에 붙이기 — ModelEngine 과 같은 원리

이게 **커스텀 몹 외형**의 핵심입니다.

```mcfunction
# ① 본체 (보이지 않는 좀비) — 히트박스·AI·체력 담당
summon minecraft:zombie ~ ~ ~ {Tags:["study.boss"],active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b}],PersistenceRequired:1b}

# ② 모델 소환
function study:display/models/dragon

# ③ 탑승시키기
ride @e[tag=study.model.dragon,limit=1,sort=nearest] mount @e[tag=study.boss,limit=1,sort=nearest]
```

이제 좀비가 움직이면 모델이 따라옵니다. 플레이어는 드래곤을 보고 때리지만
실제로는 안 보이는 좀비를 때리는 것입니다.

### 주의사항

| 문제 | 해결 |
|---|---|
| 모델이 몹보다 크면 히트박스가 안 맞는다 | `scale` 속성으로 몹 크기를 키운다: `attribute @s minecraft:scale base set 2` |
| 모델이 몹의 회전을 안 따른다 | 모델을 `Rotation` 을 매 틱 복사하거나, `teleport_duration` 을 설정 |
| 몹이 죽으면 모델이 남는다 | **반드시** 사망 처리에서 `kill @e[tag=study.model.dragon]` |
| 모델이 땅에 파묻힌다 | `transformation.translation[1]` 로 위로 올린다 |
| 몹의 기본 모습이 보인다 | `invisibility` 효과 (`show_particles:0b`), 또는 장비를 다 벗긴다 |

### 회전 동기화

`ride` 로 태우면 위치는 따라오지만 **회전(yaw)** 은 별도입니다.
매 틱 복사하면 자연스러워집니다.

```mcfunction
# tick 에서 (모델 엔티티로서 실행)
execute on vehicle store result score #yaw study.tmp run data get entity @s Rotation[0] 1
execute store result entity @s Rotation[0] float 1 run scoreboard players get #yaw study.tmp
```

`execute on vehicle` 은 탈것으로 실행 맥락을 옮깁니다 (1.19.4+).
관계 종류: `vehicle`, `passengers`, `owner`, `target`, `attacker`, `leasher`, `origin`, `controller`

---

## 6. 애니메이션

### 원리 — 보간이 전부

`transformation` 을 바꾸기 **전에** 보간 값을 설정하면 마인크래프트가
부드럽게 이어 줍니다.

```mcfunction
data modify entity @s interpolation_duration set value 4    # 4틱에 걸쳐
data modify entity @s start_interpolation set value 0       # 지금부터
data modify entity @s transformation.translation set value [0f,1.6f,0f]
```

**이 두 줄을 빼먹으면 순간이동처럼 뚝뚝 끊깁니다.** 애니메이션의 90%가 이것입니다.

### 계단식 근사 (이 저장소의 방식)

데이터팩에 삼각함수가 없어서 사인파를 못 만듭니다. 구간을 나눠 근사합니다.

```mcfunction
# study:display/model_animate.mcfunction
scoreboard players add @s study.anim 1
execute if score @s study.anim matches 60.. run scoreboard players set @s study.anim 0

data modify entity @s interpolation_duration set value 4
data modify entity @s start_interpolation set value 0

execute if score @s study.anim matches 0..14  run data modify entity @s transformation.translation[1] set value 1.40f
execute if score @s study.anim matches 15..29 run data modify entity @s transformation.translation[1] set value 1.55f
execute if score @s study.anim matches 30..44 run data modify entity @s transformation.translation[1] set value 1.65f
execute if score @s study.anim matches 45..59 run data modify entity @s transformation.translation[1] set value 1.55f
```

프레임 수를 늘리면 부드러워집니다. 20~30 구간이면 충분히 자연스럽습니다.

### BDEngine 의 Animation 기능

BDEngine 자체에 애니메이션 탭이 있습니다. 키프레임을 찍고
**[Export] → [Datapack]** 하면 프레임별 함수가 생성됩니다.
그걸 타이머로 순서대로 호출하면 됩니다.

```mcfunction
# 프레임 재생 예시
scoreboard players add @s study.anim 1
execute if score @s study.anim matches 1  run function anim:walk/frame_1
execute if score @s study.anim matches 3  run function anim:walk/frame_2
execute if score @s study.anim matches 5  run function anim:walk/frame_3
execute if score @s study.anim matches 7.. run scoreboard players set @s study.anim 0
```

**부위별 그룹으로 만들어 두면** 팔만 움직이고 다리는 다른 동작을 하게 조합할 수 있습니다.
이게 "골격 애니메이션"의 근사입니다.

### 회전 애니메이션 — 간단한 방법

Y축 단순 회전은 엔티티 `Rotation` 으로도 됩니다.

```mcfunction
execute store result score #r study.tmp run data get entity @s Rotation[0] 1
scoreboard players add #r study.tmp 3
execute if score #r study.tmp matches 360.. run scoreboard players set #r study.tmp 0
execute store result entity @s Rotation[0] float 1 run scoreboard players get #r study.tmp
```

`block/tick_lamp.mcfunction` 이 실제 예입니다.

---

## 7. RPG 캐릭터 만들기 — 실전

BDEngine 캐릭터를 "말 걸 수 있는 NPC"로 만드는 전체 구성입니다.

```
① interaction 엔티티   ← 클릭 판정 박스 (핵심!)
② BDEngine 모델        ← 외형
③ text_display         ← 머리 위 이름·대화
④ (선택) marker/좀비    ← AI 로 걸어다니게 할 경우
```

### 클릭 감지

```mcfunction
summon minecraft:interaction ~ ~ ~ {Tags:["study.npc_hit"],width:1.0f,height:2.0f,response:1b}
```

플레이어가 우클릭하면 그 엔티티에 NBT 가 생깁니다:
- `interaction:{player:[I;...],timestamp:...}` — 우클릭
- `attack:{player:[I;...],timestamp:...}` — 좌클릭

```mcfunction
# tick 에서
execute as @e[type=interaction,tag=study.npc_hit] if data entity @s interaction run function study:display/npc_talk

# npc_talk 안에서 반드시!
data remove entity @s interaction
data remove entity @s attack
```

**지우지 않으면 대화가 무한 반복됩니다.**

`response:1b` 를 넣으면 클릭할 때 팔을 흔드는 모션이 나와 반응이 있다는 느낌을 줍니다.

### 클릭한 사람 특정하기

```mcfunction
# UUID 를 스토리지로 옮겨 정확히 지목
data modify storage study:tmp clicker set from entity @s interaction.player
# 그 UUID 를 가진 플레이어에게만 메시지 (매크로 또는 근접 @p 로 근사)
```

단일 플레이어 환경이면 `@p` 로 충분합니다. 멀티에서 정확히 하려면 UUID 비교가 필요합니다.

### 걸어다니는 NPC

```mcfunction
# 좀비를 베이스로 쓰되 공격성을 없앤다
summon minecraft:zombie ~ ~ ~ {Tags:["study.npc_body"],NoAI:0b,PersistenceRequired:1b,Silent:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b}],attributes:[{id:"minecraft:movement_speed",base:0.15}]}
# 공격 못 하게
attribute @e[tag=study.npc_body,limit=1] minecraft:attack_damage base set 0
```

또는 `NoAI:1b` 로 두고 직접 `tp` 로 경로를 만들면 완전한 커스텀 이동이 됩니다
([10 커스텀 몹](10-마스터-커스텀몹.md) 참고).

---

## 8. 성능 관리 — 반드시 읽어라

디스플레이 엔티티는 가볍지만 **무한하지 않습니다.**

| 항목 | 권장 |
|---|---|
| 한 모델의 조각 수 | 100개 이하. 500개 넘으면 체감 렉 |
| 월드 전체 디스플레이 엔티티 | 2000개 이하 |
| `view_range` | 작게 설정 (1.0 → 0.3). 멀리서 안 보이게 |
| `width`/`height` | 0 이 아닌 값을 주면 컬링이 작동해 성능↑ |
| 매 틱 애니메이션 | 대상이 많으면 틱 분산 (4틱마다 등) |
| 안 쓰는 모델 | **즉시 kill.** 태그 규칙을 지켜라 |

```mcfunction
# 근처에 플레이어가 없으면 애니메이션 정지 (큰 최적화)
execute unless entity @a[distance=..32] run return 0
```

### 청소 습관

모든 소환에 `study.entity` 태그를 붙이면:
```mcfunction
kill @e[tag=study.entity]
```
한 줄로 정리됩니다. 이 습관이 나중에 몇 시간을 아껴 줍니다.

주기적으로 확인:
```mcfunction
/execute if entity @e[type=block_display] run say block_display 존재
/kill @e[type=block_display,tag=]      # 태그 없는 유령 조각 청소
```

---

## 9. 실습

```mcfunction
/function study:display/model_load       # 수동 조립 예시 모델 소환
/function study:display/npc_spawn        # NPC 배치 (우클릭해 보라)
/kill @e[tag=study.model]                # 모델 제거
/function study:util/cleanup             # 전부 정리
```

`display/model_load.mcfunction` 을 열어 보면 부모 1개 + 자식 2개로 조립된
`block_display` 구조를 볼 수 있습니다. BDEngine 이 만드는 것과 같은 형태입니다.

---

## 10. 다음 단계

- [10 커스텀 몹·보스](10-마스터-커스텀몹.md) — 이 모델에 능력과 AI 를 붙인다
- [14 MythicCraft 대조표](14-MythicCraft대조표.md) — ModelEngine 기능 대응표
