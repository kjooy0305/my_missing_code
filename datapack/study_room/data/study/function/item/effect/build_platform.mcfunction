# study:item/effect/build_platform
# 명중 지점에 5x5 발판.
#
# ★ fill 의 4가지 모드 — 반드시 구분해서 외워라
#   replace (기본) : 범위의 모든 블록을 교체
#   keep           : 공기만 교체. 기존 건축물을 절대 훼손하지 않는다  ← 여기서 사용
#   destroy        : 원래 블록을 아이템으로 드롭시키며 교체
#   hollow         : 겉면만 채우고 속은 공기로
#   outline        : 겉면만 채우고 속은 그대로
#   replace <필터> : 특정 블록만 골라 교체 (예: replace minecraft:stone)

fill ~-2 ~ ~-2 ~2 ~ ~2 minecraft:smooth_quartz keep

particle minecraft:end_rod ~ ~0.6 ~ 1.5 0.2 1.5 0.02 30 normal @a
playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 1 1
