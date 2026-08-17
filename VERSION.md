# 버전 대응 — 26.2 에서 뭔가 안 될 때 보는 문서

## 이 저장소의 전제

이 저장소는 **1.21.x 계열 문법**으로 작성되었습니다. 구체적으로:

- 데이터팩 폴더 이름은 **단수형** (`function`, `loot_table`, `advancement`, `structure`)
- 아이템은 **NBT `tag` 가 아니라 컴포넌트** (`[minecraft:item_name=...]`)
- 텍스트 컴포넌트는 **NBT 형태** (`item_name={text:"x",color:"red"}`)
- 클릭 이벤트는 **`click_event` + `command`** (구버전은 `clickEvent` + `value`)
- 속성 ID에 **`generic.` 접두사 없음** (`minecraft:max_health`)
- 엔티티 속성은 **`attributes:[{id:..,base:..}]`** (구버전 `Attributes:[{Name:..,Base:..}]`)
- 장비는 **`equipment:{head:..,mainhand:..}`** (구버전 `ArmorItems`/`HandItems`)
- 아이템 외형은 **아이템 모델 정의** `assets/<ns>/items/*.json` (구버전 `custom_model_data` + `overrides`)

**확인하지 못한 것**: 26.2 의 정확한 `pack_format` 숫자, 26.x 에서 새로 추가·변경된 명령어.
그래서 아래 대응책을 넣어 두었습니다.

---

## 1. pack_format 맞추기

`pack.mcmeta` 두 개(`datapack/study_room/`, `resourcepack/study_room/`)에 이렇게 들어 있습니다:

```json
{
  "pack": {
    "description": "...",
    "pack_format": 61,
    "supported_formats": { "min_inclusive": 48, "max_inclusive": 9999 }
  }
}
```

`supported_formats` 범위 안에 들어가면 **숫자가 정확하지 않아도 경고 없이 로드**됩니다.
그래도 정확히 맞추고 싶다면:

### 내 버전의 숫자를 알아내는 확실한 방법

`.minecraft/versions/26.2/26.2.jar` 를 압축 프로그램으로 열고 **`version.json`** 을 봅니다:

```json
{
  "id": "26.2",
  "pack_version": { "resource": 63, "data": 88 }
}
```

`data` = 데이터팩용, `resource` = 리소스팩용 숫자입니다. 그 다음:

```bash
python3 tools/set_pack_format.py --from-jar "~/.minecraft/versions/26.2/26.2.jar"
# 또는 직접
python3 tools/set_pack_format.py --data 88 --resource 63
```

### 참고: 알려진 숫자 (1.21 계열)

| 버전 | 데이터팩 | 리소스팩 |
|---|---|---|
| 1.21 / 1.21.1 | 48 | 34 |
| 1.21.2 / 1.21.3 | 57 | 42 |
| 1.21.4 | 61 | 46 |
| 1.21.5 | 71 | 55 |
| 26.2 | **jar 에서 확인** | **jar 에서 확인** |

숫자가 안 맞을 때 나오는 증상: 데이터팩 목록에 **빨간색/노란색**으로 표시되거나
"이 팩은 다른 버전용입니다" 경고가 뜹니다. `supported_formats` 가 있으면 대부분 그냥 작동합니다.

---

## 2. 버전에 민감한 부분 — 구/신 문법 대조표

문제가 생기면 아래 표에서 **반대쪽 문법으로 바꿔** 보세요.
각 항목이 어느 파일에 쓰였는지도 적어 두었습니다.

### 2-1. 텍스트 컴포넌트 (가장 자주 문제 되는 부분)

| | 문법 |
|---|---|
| **1.21.5+ (이 저장소)** | `minecraft:item_name={text:"번개 지팡이",color:"aqua"}` |
| 1.20.5 ~ 1.21.4 | `minecraft:item_name='{"text":"번개 지팡이","color":"aqua"}'` |

영향받는 파일: `item/give_all`, `mob/summon_boss`, `mob/summon_grunt`,
`reward/boss_slain`, `recipe/*.json`, `util/room_setup`

증상: `/reload` 나 `/function` 실행 시 **"Expected ..." 파싱 오류**

### 2-2. 클릭·호버 이벤트

| | 문법 |
|---|---|
| **1.21.5+ (이 저장소)** | `{"click_event":{"action":"run_command","command":"/function x"}}` |
| 1.21.4 이하 | `{"clickEvent":{"action":"run_command","value":"/function x"}}` |
| | 호버도 같은 방식: `hover_event`+`value` ↔ `hoverEvent`+`value` |

영향받는 파일: `lesson/menu`, `lesson/l01`~`l08`, `rpg/init_player`,
`rpg/level_up_effect`, `display/npc_talk`, `util/give_book`, `core/load`

증상: 메뉴가 출력되지만 **눌러도 아무 일이 없다**

### 2-3. 엔티티 속성

| | 문법 |
|---|---|
| **1.21.5+ (이 저장소)** | `attributes:[{id:"minecraft:max_health",base:400}]` |
| 1.21.2 ~ 1.21.4 | `attributes:[{id:"minecraft:max_health",base:400}]` (동일) |
| 1.21 / 1.21.1 | `Attributes:[{Name:"minecraft:max_health",Base:400}]` |
| 1.20.x 이하 | `Attributes:[{Name:"minecraft:generic.max_health",Base:400}]` |

영향받는 파일: `mob/summon_boss`, `mob/summon_grunt`

`/attribute` 명령도 같은 규칙입니다: `attribute @s minecraft:max_health base set 30`
(구버전은 `minecraft:generic.max_health`)

### 2-4. 몹 장비

| | 문법 |
|---|---|
| **1.21.5+ (이 저장소)** | `equipment:{head:{id:"minecraft:x",count:1},mainhand:{...}}` |
| 1.21.4 이하 | `ArmorItems:[{발},{다리},{몸통},{머리}], HandItems:[{주손},{보조손}]` |

영향받는 파일: `mob/summon_boss`, `mob/summon_grunt`, `display/npc_spawn`

증상: 몹이 소환되지만 **장비를 안 들고 있다** (또는 파싱 오류)

### 2-5. 아이템 외형

| | 문법 |
|---|---|
| **1.21.4+ (이 저장소)** | `minecraft:item_model="study:magic_wand"` + `assets/study/items/magic_wand.json` |
| 1.21.3 이하 | `minecraft:custom_model_data=1` + 바닐라 모델에 `overrides` |
| 1.20.4 이하 | `{CustomModelData:1}` (NBT) |

구버전 방식은 [examples/legacy_custom_model_data/README.md](examples/legacy_custom_model_data/README.md) 에 전부 정리해 두었습니다.

증상: 리소스팩을 켰는데 **아이템이 원래 모습(당근낚싯대 등)으로 보인다**

### 2-6. 책 페이지

| | 문법 |
|---|---|
| **1.21.5+** | `pages:[{raw:'[{"text":"..."}]'}]` |
| 1.20.5 ~ 1.21.4 (이 저장소) | `pages:['[{"text":"..."}]']` |

영향받는 파일: `util/give_book`

증상: 책은 받아지지만 **페이지가 비어 있거나 오류**

### 2-7. 폴더 이름 (1.21 에서 단수형으로 변경)

| 구버전 | 신버전 (이 저장소) |
|---|---|
| `functions/` | `function/` |
| `advancements/` | `advancement/` |
| `loot_tables/` | `loot_table/` |
| `predicates/` | `predicate/` |
| `recipes/` | `recipe/` |
| `item_modifiers/` | `item_modifier/` |
| `structures/` | `structure/` |
| `tags/functions/` | `tags/function/` |
| `tags/blocks/` | `tags/block/` |
| `tags/entity_types/` | `tags/entity_type/` |

`python3 tools/validate.py` 가 이 실수를 자동으로 잡아 줍니다.

증상: 데이터팩이 로드되지만 **함수가 아예 존재하지 않는다** (`/function` 자동완성에 안 나옴)

---

## 3. 26.x 에서 새로 생겼을 수 있는 것

확인하지 못했지만 1.21 후반에 도입된 기능들입니다. 있으면 활용하고, 없으면 무시하세요.

| 기능 | 확인 방법 |
|---|---|
| `/dialog` (커스텀 대화창) | 채팅에 `/dialog` 입력 → 자동완성에 나오는지 |
| `/waypoint` (지점 표시) | 같은 방법 |
| `/rotate` (엔티티 회전) | 같은 방법 |
| `/tick` (틱 속도 제어) | `/tick rate 5` 로 테스트 (디버깅에 매우 유용) |
| `/random` (난수) | `/random value 1..6` |
| `/return run` | 이 저장소가 이미 사용 중 (1.20.2+) |
| `execute if items` | 이 저장소는 더 호환성 좋은 `@s[nbt={...}]` 방식을 사용 |

자동완성에 나오면 사용 가능한 명령입니다. 이게 가장 빠른 확인법입니다.

---

## 4. 문제 진단 순서

1. `/reload` → **빨간 오류 메시지를 읽는다**. 파일 경로와 이유가 나온다.
2. `/datapack list` → `study_room` 이 **활성 목록**에 있는지 확인.
3. `python3 tools/validate.py` → 오타·경로 오류·매크로 실수를 잡는다.
4. `/function study:` 까지 입력 → **자동완성 목록**에 함수가 뜨는지 확인.
   안 뜨면 폴더 이름(단수/복수) 문제다.
5. 함수는 실행되는데 효과가 없으면 → `/gamerule sendCommandFeedback true` 로 켜고
   한 줄씩 직접 실행해 본다.
6. 특정 줄이 의심되면 그 줄을 채팅에 그대로 붙여넣어 본다. 오류 메시지가 바로 나온다.

---

## 5. 한 곳만 고치면 되게 만든 이유

이 저장소는 버전 의존적인 값을 **`pack.mcmeta` 두 파일**로 모았고,
문법 차이는 **파일 맨 위 주석**에 대안을 적어 두었습니다.
그래서 26.2 에서 뭔가 다르더라도, 전체를 다시 쓰는 게 아니라
해당 항목만 위 표대로 바꾸면 됩니다.
