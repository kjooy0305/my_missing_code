# study:lesson/l03_commandblock — 커맨드 블록 완전 가이드
tellraw @s [{"text":"\n▬▬▬ 3. 커맨드 블록 ▬▬▬","color":"aqua","bold":true}]
tellraw @s [{"text":"얻는 법: ","color":"gold"},{"text":"/give @s command_block","color":"yellow"},{"text":"  (크리에이티브 인벤토리에 없다)","color":"gray"}]
tellraw @s [{"text":"3종류","color":"gold","bold":true}]
tellraw @s [{"text":"  주황 임펄스(Impulse)","color":"gold"},{"text":"  — 리드스톤 신호를 받을 때 1회","color":"gray"}]
tellraw @s [{"text":"  보라 리피팅(Repeating)","color":"light_purple"},{"text":" — 매 틱(1초 20번) 실행","color":"gray"}]
tellraw @s [{"text":"  초록 체인(Chain)","color":"green"},{"text":"     — 자기를 향한 블록이 실행된 직후 실행","color":"gray"}]
tellraw @s [{"text":"  ※ 종류는 GUI 왼쪽 위 버튼으로 바꾼다 (블록을 다시 놓을 필요 없다)","color":"dark_gray"}]

tellraw @s [{"text":"2가지 모드 버튼","color":"gold","bold":true}]
tellraw @s [{"text":"  조건부(Conditional) / 무조건(Unconditional)","color":"yellow"},{"text":"   조건부 = 바로 앞 블록이 '성공'했을 때만 실행","color":"gray"}]
tellraw @s [{"text":"  리드스톤 필요(Needs Redstone) / 항상 활성(Always Active)","color":"yellow"},{"text":"   리피팅·체인은 보통 '항상 활성'","color":"gray"}]

tellraw @s [{"text":"체인 연결 규칙 (가장 많이 실수하는 부분)","color":"gold","bold":true}]
tellraw @s [{"text":"  1) 체인 블록은 ","color":"gray"},{"text":"바라보는 방향의 반대쪽","color":"yellow"},{"text":"에서 신호를 받는다","color":"gray"}]
tellraw @s [{"text":"  2) 리피팅 → 체인 → 체인 → ... 로 한 줄로 세운다","color":"gray"}]
tellraw @s [{"text":"  3) 체인은 같은 틱에 순서대로 실행된다 (한 틱에 수백 개도 가능)","color":"gray"}]
tellraw @s [{"text":"  4) 방향이 틀리면 조용히 아무 일도 안 일어난다 → F3+B 로 화살표 확인","color":"gray"}]

tellraw @s [{"text":"성공 조건(Success Count)","color":"gold","bold":true}]
tellraw @s [{"text":"  커맨드 블록은 실행 결과를 숫자로 남긴다. 이걸 비교기(Comparator)로 읽는다.","color":"gray"}]
tellraw @s [{"text":"  예) /execute if entity @a[distance=..5] → 사람이 있으면 성공 → 비교기 신호 ON","color":"gray"}]
tellraw @s [{"text":"  즉 커맨드 블록 + 비교기 = ","color":"gray"},{"text":"조건 감지 센서","color":"yellow"}]

tellraw @s [{"text":"실전 패턴","color":"gold","bold":true}]
tellraw @s [{"text":"  · 상시 감시:  리피팅[항상활성] ","color":"gray"},{"text":"execute as @a[tag=!seen] run function ...","color":"yellow"}]
tellraw @s [{"text":"  · 밟으면 발동: 압력판 → 임펄스","color":"gray"}]
tellraw @s [{"text":"  · 순차 연출:  리피팅에 타이머 점수 + 체인 여러 개","color":"gray"}]
tellraw @s [{"text":"  · 명령 블록 최소화: 커맨드 블록 안에는 ","color":"gray"},{"text":"function 한 줄","color":"yellow"},{"text":"만 넣고 나머지는 데이터팩으로","color":"gray"}]

tellraw @s [{"text":"주의사항","color":"gold","bold":true}]
tellraw @s [{"text":"  · 명령어 길이 한계 32500자. 넘으면 데이터팩을 써라","color":"gray"}]
tellraw @s [{"text":"  · 커맨드 블록 안에서는 앞에 / 를 붙이지 않아도 된다","color":"gray"}]
tellraw @s [{"text":"  · 리피팅 블록이 많으면 렉이 심해진다. 3~4개 이상이면 데이터팩으로 옮겨라","color":"gray"}]
tellraw @s [{"text":"  · /gamerule commandBlockOutput false","color":"yellow"},{"text":"  로 채팅 도배를 끈다","color":"gray"}]
tellraw @s [{"text":"  · 서버라면 server.properties 의 enable-command-block=true 필요","color":"gray"}]

tellraw @s [{"text":"  ▸ 실습: ","color":"dark_gray"},{"text":"[커맨드 블록 8개 받기]","color":"aqua","click_event":{"action":"run_command","command":"/give @s command_block 8"}},{"text":" "},{"text":"[실험대로 이동]","color":"aqua","click_event":{"action":"run_command","command":"/function study:util/room_setup"}}]
tellraw @s [{"text":"  ▸ 다음: ","color":"dark_gray"},{"text":"[4. 구조물 블록]","color":"aqua","click_event":{"action":"run_command","command":"/function study:lesson/l04_structure"}},{"text":"   "},{"text":"[메뉴]","color":"gray","click_event":{"action":"run_command","command":"/function study:lesson/menu"}}]
