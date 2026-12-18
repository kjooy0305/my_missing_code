# study:core/load
# 데이터팩이 로드/리로드될 때마다 1회 실행된다.
# minecraft:load 함수 태그에 등록되어 있다. (data/minecraft/tags/function/load.json)
#
# ★ 원칙: load 에서는 "선언"만 한다. 스코어보드/팀/기본값 세팅.
#   월드를 건드리는 작업(블록 배치 등)은 절대 여기 넣지 않는다.
#   리로드마다 실행되므로 중복 실행에 안전해야 한다.

# ── 1. 스코어보드 목표 등록 ────────────────────────────────
# 이미 있으면 오류 메시지가 나오지만 무해하다. 숨기려면 앞에 execute unless 를 쓴다.
scoreboard objectives add study.sys dummy
scoreboard objectives add study.tmp dummy
scoreboard objectives add study.id dummy

# RPG 스탯
scoreboard objectives add study.level dummy [{"text":"레벨","color":"gold"}]
scoreboard objectives add study.exp dummy [{"text":"경험치","color":"green"}]
scoreboard objectives add study.expmax dummy
scoreboard objectives add study.mana dummy [{"text":"마나","color":"aqua"}]
scoreboard objectives add study.manamax dummy
scoreboard objectives add study.class dummy
scoreboard objectives add study.str dummy
scoreboard objectives add study.dex dummy
scoreboard objectives add study.int dummy
scoreboard objectives add study.points dummy

# 쿨다운 (틱 단위로 감소)
scoreboard objectives add study.cd1 dummy
scoreboard objectives add study.cd2 dummy
scoreboard objectives add study.cd3 dummy

# 몹/보스
scoreboard objectives add study.hp dummy
scoreboard objectives add study.phase dummy
scoreboard objectives add study.timer dummy
scoreboard objectives add study.anim dummy

# ── 2. 커스텀 아이템 사용 감지용 통계 기반 목표 ──────────────
# used:<아이템> = 그 아이템을 우클릭(사용)한 횟수. 우클릭 트리거의 표준 기법.
scoreboard objectives add study.use.carrot_on_a_stick minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add study.use.warped_fungus_on_a_stick minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add study.use.stick minecraft.used:minecraft.stick
scoreboard objectives add study.use.blaze_rod minecraft.used:minecraft.blaze_rod
scoreboard objectives add study.use.book minecraft.used:minecraft.written_book
# 웅크리기 감지(스킬 조합용)
scoreboard objectives add study.sneak minecraft.custom:minecraft.sneak_time
# 점프 감지
scoreboard objectives add study.jump minecraft.custom:minecraft.jump
# 사망/처치 카운트
scoreboard objectives add study.deaths deathCount
scoreboard objectives add study.kills totalKillCount

# ── 3. 팀 ────────────────────────────────────────────────
team add study_npc
team modify study_npc color yellow
team modify study_npc nametagVisibility always
team modify study_npc collisionRule never

team add study_boss
team modify study_boss color dark_red
team modify study_boss friendlyFire true

team add study_hidden
team modify study_hidden nametagVisibility never

# ── 4. 보스바 ─────────────────────────────────────────────
bossbar add study:boss [{"text":"???","color":"dark_red"}]
bossbar set study:boss color red
bossbar set study:boss style notched_10
bossbar set study:boss max 400
bossbar set study:boss visible false

# ── 5. 시스템 기본값 (없을 때만 넣는다 = 리로드 안전) ─────────
scoreboard players add #installed study.sys 0
scoreboard players add #tick study.sys 0
scoreboard players add #hud_enabled study.sys 0
execute unless score #hud_enabled study.sys matches 1.. run scoreboard players set #hud_enabled study.sys 1

# 상수 저장 (나눗셈용 등)
scoreboard players set #100 study.sys 100
scoreboard players set #20 study.sys 20

# ── 6. 데이터 스토리지 초기화 ───────────────────────────────
# 스토리지는 월드에 영구 저장되는 NBT 저장소. 설정값·목록 보관에 쓴다.
execute unless data storage study:config {} run data merge storage study:config {version:"1.0",lesson_msg:1b,boss_scale:1.0f}

# ── 7. 로드 알림 ──────────────────────────────────────────
tellraw @a [{"text":"[Study] ","color":"gold","bold":true},{"text":"데이터팩 로드 완료. ","color":"white","bold":false},{"text":"[학습 메뉴 열기]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/function study:lesson/menu"},"hover_event":{"action":"show_text","value":"클릭하면 학습 메뉴가 열립니다"}}]
