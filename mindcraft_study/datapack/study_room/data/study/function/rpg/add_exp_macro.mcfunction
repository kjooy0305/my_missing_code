# study:rpg/add_exp_macro
# ══════════════════════════════════════════════════════════
# 매크로(Macro) — 1.20.2 부터 추가된 데이터팩의 게임 체인저
#
# $(변수) 를 쓰고 줄 앞에 $ 를 붙이면, 함수 호출 시 넘긴 값으로 치환된다.
# 이전에는 "숫자를 명령어에 넣을 수 없다"가 데이터팩 최대 한계였다. 매크로가 이걸 깼다.
#
# 호출법 A — 직접 인수 전달:
#   function study:rpg/add_exp_macro {amount:50}
# 호출법 B — 스토리지에서 읽어오기:
#   function study:rpg/add_exp_macro with storage study:tmp args
#
# ★ 주의
#   - $ 로 시작하는 줄은 매크로 줄. 호출할 때마다 명령어를 새로 컴파일하므로 약간 느리다.
#     매 틱 수천 번 돌리는 곳에는 쓰지 마라.
#   - 전달한 값이 없으면 함수 실행이 실패한다. 기본값을 미리 스토리지에 넣어두는 습관을 들여라.
# ══════════════════════════════════════════════════════════

$scoreboard players add @s study.exp $(amount)
$tellraw @s [{"text":"+ ","color":"green"},{"text":"$(amount)","color":"green","bold":true},{"text":" 경험치","color":"dark_green","bold":false}]
function study:rpg/add_exp
