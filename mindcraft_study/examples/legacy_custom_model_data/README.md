# 구버전 방식: custom_model_data + overrides

**1.21.4 미만**에서는 `assets/<ns>/items/*.json` (아이템 모델 정의)이 없다.
대신 **바닐라 아이템 모델을 덮어쓰고 `custom_model_data` 값으로 분기**하는 방식을 썼다.

## 구조

```
assets/minecraft/models/item/carrot_on_a_stick.json   ← 바닐라 모델을 덮어쓴다
assets/study/models/item/magic_wand.json              ← 실제 커스텀 모델
assets/study/textures/item/magic_wand.png
```

## carrot_on_a_stick.json (덮어쓰기용)

```json
{
  "parent": "minecraft:item/handheld",
  "textures": { "layer0": "minecraft:item/carrot_on_a_stick" },
  "overrides": [
    { "predicate": { "custom_model_data": 1 }, "model": "study:item/magic_wand" },
    { "predicate": { "custom_model_data": 2 }, "model": "study:item/soul_sword" },
    { "predicate": { "custom_model_data": 3 }, "model": "study:item/study_lamp" }
  ]
}
```

## give 명령 (버전별)

| 버전 | 명령 |
|---|---|
| ~1.20.4 | `/give @s carrot_on_a_stick{CustomModelData:1}` |
| 1.20.5~1.21.3 | `/give @s carrot_on_a_stick[minecraft:custom_model_data=1]` |
| 1.21.4+ | `/give @s carrot_on_a_stick[minecraft:custom_model_data={floats:[1]}]` |
| 1.21.4+ (권장) | `/give @s carrot_on_a_stick[minecraft:item_model="study:magic_wand"]` |

## 왜 신방식이 더 좋은가

- 바닐라 모델을 **덮어쓰지 않는다** → 다른 리소스팩과 충돌하지 않는다
- 숫자가 아니라 **이름**으로 관리한다 → 100개가 넘어가도 헷갈리지 않는다
- 조건부 모델(`minecraft:condition`, `minecraft:select`, `minecraft:range_dispatch`)로
  들고 있을 때 / 사용 중일 때 / 내구도별로 모델을 바꿀 수 있다

## 신방식의 조건부 모델 예시

```json
{
  "model": {
    "type": "minecraft:condition",
    "property": "minecraft:using_item",
    "on_true":  { "type": "minecraft:model", "model": "study:item/magic_wand_charging" },
    "on_false": { "type": "minecraft:model", "model": "study:item/magic_wand" }
  }
}
```

사용 가능한 `property` 예: `using_item`, `selected`, `carried`, `fishing_rod/cast`,
`bundle/has_selected_item`, `damaged`, `custom_model_data`.

`range_dispatch` 로 내구도·충전량에 따라 여러 단계 모델을 만들 수도 있다.
