# study:mob/boss_death_check
# 보스바 표시 여부를 점수로 읽어와, 켜져 있었다면 사망 처리를 한다.
execute store result score #bar_visible study.tmp run bossbar get study:boss players
execute if score #boss_phase study.phase matches 1.. run function study:mob/boss_death
