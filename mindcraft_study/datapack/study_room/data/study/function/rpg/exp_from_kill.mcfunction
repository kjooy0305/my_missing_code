# study:rpg/exp_from_kill
# 발전 과제 rewards.function 으로 호출된다.
#
# ★ 반복 획득의 핵심: advancement revoke
#   발전 과제는 한 번 달성하면 다시 걸리지 않는다.
#   보상 함수에서 되돌려야 다음 처치에도 작동한다.

function study:rpg/add_exp_macro {amount:15}
advancement revoke @s only study:kill_hostile
