# 14. MythicCraft 기능 → 데이터팩 대조표

## 0. 먼저 정직한 사실

**mythiccraft.io 의 제품들은 전부 서버 플러그인(Paper/Spigot)입니다. 데이터팩이 아닙니다.**

| 제품 | 무엇 | 가격 |
|---|---|---|
| **MythicMobs** | 커스텀 몹 + 스킬 시스템 | 무료판 / 유료(Premium) |
| **ModelEngine** | 커스텀 엔티티 모델 + 애니메이션 | 유료 |
| **MythicCrucible** | 커스텀 아이템·가구·블록 | 유료 |
| **MythicDungeons** | 인스턴스 던전 | 유료 |
| **MythicAchievements** | 커스텀 업적 | 유료 |

### 무엇이 다른가

| | 플러그인 | 데이터팩 |
|---|---|---|
| 필요 환경 | **Paper/Spigot 서버** | 바닐라 어디서나 (싱글 포함) |
| 플레이어 설치 | 불필요 | 불필요 (리소스팩만 필요) |
| 작성 언어 | YAML | mcfunction + JSON |
| 새 엔티티 종류 | 사실상 가능 (패킷 조작) | 불가 (바닐라 재활용) |
| 골격 애니메이션 | 진짜 본(bone) 애니메이션 | 디스플레이 엔티티로 근사 |
| 스킬 표현력 | 매우 높음 (전용 문법) | 높음 (직접 구현) |
| 성능 | 최적화됨 | tick 설계에 달림 |
| 비용 | 일부 유료 | 무료 |
| 학습 곡선 | YAML 문법 익히면 빠름 | 낮은 수준부터 이해해야 함 |

### 결론

**기능의 70~80% 는 데이터팩으로 재현 가능합니다.**
못 하는 것은 아래 "불가능" 표에 명시했습니다.
싱글플레이 맵이나 바닐라 서버라면 데이터팩이 유일한 선택이고,
Paper 서버를 운영하고 시간이 아깝다면 플러그인이 합리적입니다.

---

## 1. MythicMobs → 데이터팩

### 몹 정의

```yaml
# MythicMobs (mobs/watcher.yml)
AncientWatcher:
  Type: ZOMBIE
  Display: '&4고대의 감시자'
  Health: 400
  Damage: 14
  Armor: 8
  Options:
    MovementSpeed: 0.26
    KnockbackResistance: 0.9
    FollowRange: 48
    PreventOtherDrops: true
    Silent: false
    AlwaysShowName: false
  Equipment:
    - netherite_sword MAINHAND
  Drops:
    - netherite_ingot 2-5 1
```

```mcfunction
# 데이터팩 (mob/summon_boss.mcfunction)
summon minecraft:zombie ~ ~ ~ {
  Tags:["study.boss","study.entity"],
  CustomName:{text:"고대의 감시자",color:"dark_red",bold:true},
  CustomNameVisible:0b,
  PersistenceRequired:1b,
  Health:400f,
  attributes:[
    {id:"minecraft:max_health",base:400},
    {id:"minecraft:attack_damage",base:14},
    {id:"minecraft:armor",base:8},
    {id:"minecraft:movement_speed",base:0.26},
    {id:"minecraft:knockback_resistance",base:0.9},
    {id:"minecraft:follow_range",base:48}
  ],
  equipment:{mainhand:{id:"minecraft:netherite_sword",count:1}},
  DeathLootTable:"study:boss/study_boss"
}
```

**1:1 로 대응됩니다.** 문법만 다릅니다.

### 옵션 대조표

| MythicMobs | 데이터팩 |
|---|---|
| `Type` | `summon <엔티티>` |
| `Display` | `CustomName` |
| `Health` | `attributes` `max_health` + `Health` |
| `Damage` | `attributes` `attack_damage` |
| `Armor` | `attributes` `armor` |
| `Options.MovementSpeed` | `attributes` `movement_speed` |
| `Options.KnockbackResistance` | `attributes` `knockback_resistance` |
| `Options.FollowRange` | `attributes` `follow_range` |
| `Options.Silent` | `Silent:1b` |
| `Options.Invincible` | `Invulnerable:1b` |
| `Options.NoAI` | `NoAI:1b` |
| `Options.NoGravity` | `NoGravity:1b` |
| `Options.Glowing` | `Glowing:1b` |
| `Options.AlwaysShowName` | `CustomNameVisible:1b` |
| `Options.Despawn: false` | `PersistenceRequired:1b` |
| `Options.Scale` | `attributes` `scale` (1.20.5+) |
| `Equipment` | `equipment:{...}` |
| `Drops` | `DeathLootTable` → `loot_table` JSON |
| `Faction` | `Team` |
| `Modules.ThreatTable` | 직접 구현 (점수로 위협도 관리) |
| `LevelModifiers` | 소환 시 매크로로 능력치 조절 |

### 스킬 트리거

| MythicMobs 트리거 | 데이터팩 구현 |
|---|---|
| `~onTimer:100` | `if score #timer matches 100..` + 스킬 함수에서 리셋 |
| `~onSpawn` | 소환 함수 안에서 바로 실행 |
| `~onDeath` | 보스바 + 엔티티 부재 감지 (`mob/boss_check`) 또는 발전 과제 |
| `~onDamaged` | `damage_taken` 통계, 또는 체력 감소 감지 |
| `~onAttack` | `player_hurt_entity` 발전 과제 트리거 |
| `~onInteract` | `interaction` 엔티티의 `interaction` NBT |
| `~onPlayerKill` | `player_killed_entity` 발전 과제 |
| `~onEnterCombat` | 근처 플레이어 감지 + 태그 |
| `~onSignal` | 태그 또는 점수로 신호 전달 |
| 조건 `?~<mob.hp>0.5` | `if score #hp matches ..200` |
| 조건 `?targetwithin{d=5}` | `if entity @a[distance=..5]` |

### 스킬 메커닉

| MythicMobs 메커닉 | 데이터팩 |
|---|---|
| `damage{amount=10}` | `damage @s 10 minecraft:magic by @e[tag=boss]` |
| `heal{amount=50}` | `effect give @s instant_health` 또는 `data modify ... Health` |
| `summon{mob=X;amount=4}` | `function` 으로 소환 (**상한 검사 필수**) |
| `teleport` | `tp` |
| `velocity` | `data modify entity @s Motion set value [...]` (몹만 잘 먹는다) |
| `throw` | 위와 같음 + 크리퍼 폭발 트릭 (플레이어) |
| `effect:particles` | `particle` |
| `sound` | `playsound` |
| `message` / `actionbar` / `title` | `tellraw` / `title` |
| `potion` | `effect give` |
| `lightning` | `summon minecraft:lightning_bolt` |
| `explosion` | `summon creeper {Fuse:0,ignited:1b}` 또는 직접 데미지+파티클 |
| `setblock` / `blockmask` | `setblock` / `fill` |
| `projectile` | 커스텀 투사체 (marker + 매 틱 tp) |
| `missile` | 같은 방식 + 유도 로직 |
| `totem` | 마커 + 지속 효과 함수 |
| `aura` | 태그 + tick 함수로 지속 효과 |
| `skill{s=Other}` | `function` 호출 |
| `delay` | `schedule function ... 20t` 또는 타이머 |
| `randomskill` | `if predicate <확률>` 로 분기 |
| `orbital` | 회전 각도를 점수로 관리 + `rotated` |

### 타게터 (@Targeter)

| MythicMobs | 데이터팩 |
|---|---|
| `@Self` | `@s` |
| `@Target` | `on target` (1.19.4+) 또는 `AngryAt` UUID |
| `@PlayersInRadius{r=10}` | `@a[distance=..10]` |
| `@EntitiesInRadius{r=10}` | `@e[distance=..10,type=...]` |
| `@NearestPlayer` | `@p` |
| `@Trigger` | 트리거를 발생시킨 대상을 태그로 표시 |
| `@Origin` | `on origin` |
| `@RandomLocationsNearOrigin` | `spread` 로 무작위 위치, 또는 `random` 명령 |
| `@Forward{f=5}` | `positioned ^ ^ ^5` |
| `@Ring{r=5;p=8}` | `rotated <각도> positioned ^ ^ ^5` 를 8번 |

### 예: 실제 스킬 하나를 옮겨 보기

```yaml
# MythicMobs
Skills:
  - skill{s=GroundSlam} @Self ~onTimer:100

GroundSlam:
  Skills:
  - sound{s=entity.ravager.roar;v=2;p=0.8} @Self
  - effect:particles{p=sweep_attack;amount=40;hS=3;vS=0.2} @Self
  - delay 10
  - damage{amount=9} @PlayersInRadius{r=5}
  - throw{velocity=8;velocityY=4} @PlayersInRadius{r=5}
```

```mcfunction
# 데이터팩 — boss_tick.mcfunction
execute if score #boss_timer study.timer matches 100.. run function study:mob/skill/slam

# skill/slam.mcfunction
scoreboard players set #boss_timer study.timer 0
playsound minecraft:entity.ravager_roar hostile @a ~ ~ ~ 2 0.8
particle minecraft:sweep_attack ~ ~0.5 ~ 3 0.2 3 0 40 force @a
# delay 10 → schedule 또는 타이머로 분리
schedule function study:mob/skill/slam_hit 10t

# skill/slam_hit.mcfunction  (schedule 은 위치 맥락이 사라지므로 보스를 다시 찾는다)
execute as @e[type=zombie,tag=study.boss,limit=1] at @s run function study:mob/skill/slam_hit_at

# skill/slam_hit_at.mcfunction
execute as @a[distance=..5,gamemode=!creative] run damage @s 9 minecraft:mob_attack by @e[tag=study.boss,limit=1]
execute as @a[distance=..5] at @s run summon minecraft:creeper ~ ~ ~ {Tags:["study.kb"],ExplosionRadius:0b,Fuse:0,ignited:1b,Silent:1b,active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:0b}]}
kill @e[tag=study.kb,type=creeper]
```

길어 보이지만 **개념은 그대로**입니다. YAML 이 압축해 준 것을 직접 쓰는 차이입니다.

---

## 2. ModelEngine → 디스플레이 엔티티

| ModelEngine | 데이터팩 |
|---|---|
| Blockbench 모델 임포트 | **BDEngine** 으로 모델 제작 |
| `.bbmodel` → 리소스팩 자동 생성 | BDEngine Export → Command/Datapack |
| 본(bone) 계층 구조 | `Passengers` 중첩 구조 |
| 애니메이션 (walk/attack/idle) | `transformation` + `interpolation_duration` 을 프레임마다 |
| 히트박스 자동 생성 | 본체 몹의 히트박스 + `scale` 속성 |
| 마운트(탑승) 지점 | `ride` 명령 + `translation` 조절 |
| 모델 상태 전환 | 점수로 상태 관리 + 프레임 함수 호출 |
| 부분 색상 변경 | `block_display` 의 `block_state` 교체 |
| 본에 아이템 부착 | 자식 `item_display` 추가 |

### 차이가 나는 지점 — 정직하게

| | ModelEngine | 데이터팩 |
|---|---|---|
| 애니메이션 부드러움 | 진짜 골격 보간 | 계단식 근사 (프레임을 늘리면 개선) |
| 모델 복잡도 | 수백 본도 가능 | 조각 100개 이상이면 렉 |
| 애니메이션 제작 | Blockbench 에서 키프레임 | BDEngine 또는 수동 계산 |
| 회전 자유도 | 완전 자유 | 쿼터니언 직접 계산 필요 |

**실용적 결론**: 부유·회전·크기 변화·부위별 단순 동작은 데이터팩으로 충분합니다.
사람이 자연스럽게 뛰는 애니메이션 같은 건 ModelEngine 이 훨씬 낫습니다.

구현 방법은 [09 BDEngine 연동](09-마스터-BDEngine연동.md) 에 전부 있습니다.

---

## 3. MythicCrucible → 컴포넌트 + 데이터팩

| Crucible 기능 | 데이터팩 |
|---|---|
| 커스텀 아이템 | 아이템 컴포넌트 (`item_name`, `lore`, `custom_data`) |
| 아이템 외형 | `item_model` + 리소스팩 |
| 아이템 스킬 (우클릭) | `minecraft.used` 통계 + `detect` 디스패처 |
| 아이템 능력치 | `attribute_modifiers` |
| 커스텀 인챈트 | `enchantment/` 폴더 (1.21+) |
| **가구(Furniture)** | `item_display` + `interaction` + `barrier` |
| **커스텀 블록** | 바닐라 블록 상태 재활용, 또는 디스플레이 엔티티 |
| 커스텀 제작법 | `recipe/` JSON |
| 아이템 강화 | `item_modifier/` + `custom_data` 단계 관리 |
| 아이템 세트 효과 | 장비 검사 predicate + tick 함수 |
| 무기 스킬 콤보 | 점수로 콤보 카운터 + 타이머 |

### 가구 만들기 — Crucible 의 대표 기능

```mcfunction
# ① 외형
summon minecraft:item_display ~ ~ ~ {Tags:["study.furniture","study.entity"],item:{id:"minecraft:oak_stairs",count:1},transformation:{...}}
# ② 클릭 판정
summon minecraft:interaction ~ ~ ~ {Tags:["study.furniture_hit","study.entity"],width:1.0f,height:0.6f,response:1b}
# ③ 충돌 (앉을 수 있게 하려면 생략)
setblock ~ ~ ~ minecraft:barrier keep
```

앉기 구현:
```mcfunction
# 클릭 시 투명 marker 를 소환하고 태운다
summon minecraft:marker ~ ~0.2 ~ {Tags:["study.seat"]}
ride @p mount @e[tag=study.seat,limit=1,sort=nearest]
```

일어나기는 플레이어가 웅크리면 자동으로 하차합니다.

**이게 유명 서버들의 의자 구현 원리입니다.**

자세한 내용은 [07 커스텀 아이템](07-중급-커스텀아이템.md) 참고.

---

## 4. MythicDungeons → 좌표 오프셋 인스턴스

Dungeons 는 **플레이어별로 격리된 던전 인스턴스**를 만듭니다.
데이터팩으로 근사하는 방법:

### 방법 A — 좌표 오프셋

```mcfunction
# 파티마다 다른 좌표에 던전을 생성
# 파티 1 → (10000, 0, 0), 파티 2 → (20000, 0, 0) ...
scoreboard players add #dungeon_id study.sys 1
scoreboard players operation #dx study.tmp = #dungeon_id study.sys
scoreboard players operation #dx study.tmp *= #10000 study.sys
execute store result storage study:tmp x int 1 run scoreboard players get #dx study.tmp
function study:dungeon/build with storage study:tmp
```

```mcfunction
# study:dungeon/build.mcfunction
$place structure study:dungeon_room $(x) 64 0
$tp @a[tag=study.party1] $(x) 65 0
```

**`/forceload add` 로 청크를 강제 로드**해야 플레이어가 없어도 작동합니다.

### 방법 B — 커스텀 차원 여러 개

던전용 차원을 만들고 그 안에서 좌표를 나눕니다.
오버월드를 오염시키지 않는 장점이 있습니다.

### 던전 종료 후 정리

```mcfunction
fill <영역> minecraft:air
kill @e[tag=study.dungeon_entity]
forceload remove <청크>
```

**정리를 안 하면 월드 파일이 무한히 커집니다.**

---

## 5. 데이터팩으로 불가능한 것 — 정직한 목록

| 기능 | 왜 안 되나 | 현실적 대안 |
|---|---|---|
| 새 엔티티 **종류** 등록 | 레지스트리는 모드 영역 | 바닐라 몹 + 디스플레이 모델 |
| 새 블록 **종류** 등록 | 동일 | 블록 상태 재활용 / 디스플레이 엔티티 |
| 새 아이템 **종류** 등록 | 동일 | 기존 아이템 + `item_model` |
| **새 GUI 창** | 클라이언트 UI 는 리소스팩 범위 밖 | 셜커 상자 인벤토리, 책, `tellraw` 메뉴, 커스텀 폰트 오버레이 |
| 진짜 **본 애니메이션** | 디스플레이 엔티티는 개별 변환만 | 프레임 함수 + 보간으로 근사 |
| 커스텀 **포탈** | 포탈은 하드코딩 | 블록 밟으면 `tp` |
| **패킷 조작** | 데이터팩 권한 밖 | 없음 |
| 실시간 **삼각함수** | 정수 연산만 | 룩업 테이블(스토리지에 미리 계산), `store` 배율 |
| 문자열 조작·비교 | NBT 문자열 연산 불가 | 매크로 + 스토리지로 제한적 우회 |
| **플레이어 위치 강제 이동(Motion)** | 클라이언트가 무시 | `tp`, 폭발 넉백, `attack_knockback` |
| 인벤토리 실시간 감시 | 이벤트 없음 | `inventory_changed` 발전 과제 |
| 서버 외부 통신 | 불가 | 없음 |
| **커스텀 몹 AI (경로 탐색)** | 바닐라 AI 만 사용 가능 | `NoAI:1b` + 직접 `tp` 제어 |

---

## 6. 선택 가이드

### 데이터팩을 쓰세요

- 싱글플레이 맵을 배포한다
- 바닐라 서버(Realms 포함)에서 써야 한다
- 돈을 안 쓰고 싶다
- 마인크래프트 내부 구조를 배우고 싶다
- 커스텀 몹이 10종 이하이고 스킬이 단순하다

### 플러그인을 쓰세요

- Paper/Spigot 서버를 운영한다
- 커스텀 몹이 50종 이상, 스킬이 복잡하다
- 부드러운 골격 애니메이션이 필요하다
- 개발 시간이 돈보다 아깝다
- 던전 인스턴스가 핵심 기능이다

### 섞어 쓰세요

Paper 서버라면 **데이터팩과 플러그인이 함께 작동합니다.**
전리품 표·레시피·바이옴은 데이터팩으로, 복잡한 몹은 MythicMobs 로 나누는 게
실무에서 가장 흔한 구성입니다.

---

## 7. MythicMobs YAML → 데이터팩 변환 순서 (실전)

기존 MythicMobs 설정을 옮기려면:

1. **몹 정의** → `summon` 명령으로 (`Type`, `Health`, `Damage`, `Equipment`)
2. **Drops** → `loot_table` JSON
3. **Skills 목록** → tick 함수의 타이머 분기
4. **각 스킬** → 개별 `.mcfunction` 파일
5. **Targeter** → 셀렉터로 치환
6. **Conditions** → `execute if` 로 치환
7. **Model** → BDEngine 으로 다시 만들고 `ride`
8. **테스트** → 체력을 낮춰 페이즈를 빨리 확인

이 저장소의 `mob/` 폴더가 완성된 예시입니다.
`summon_boss` → `boss_tick` → `skill/*` → `phase_*` → `boss_death` 순서로 읽으면
MythicMobs 의 한 몹 정의 전체가 어떻게 분해되는지 볼 수 있습니다.

---

## 8. 다음 단계

- [10 커스텀 몹](10-마스터-커스텀몹.md) — 구현 상세
- [99 치트시트](99-치트시트.md)
