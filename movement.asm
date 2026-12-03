INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

START_X = 7
START_Y = 21
PLAYER_CHAR = '@'
LEFT_KEY = 'a'
RIGHT_KEY = 'd'
ESC_KEY = 1Bh
SCROLL_ROW = 10
ENEMY_INTERVAL = 40

.data
PlayerX        DWORD START_X
PlayerY        DWORD START_Y
PlayerVelocity DWORD 0

.code
PlayerInitialize PROC
mov PlayerX, START_X
mov PlayerY, START_Y
mov PlayerVelocity, 0
ret
PlayerInitialize ENDP

DrawPlayer PROC USES eax edx
mov dl, BYTE PTR PlayerX
mov dh, BYTE PTR PlayerY
call Gotoxy
mov al, PLAYER_CHAR
call WriteChar
ret
DrawPlayer ENDP

;NOT LEARNED IN CLASS : learned from https://csc.csudh.edu/mmccullough/asm/help/source/irvinelib/readkey.htm
CheckInput PROC USES eax ebx edx
call ReadKey
jz   InputDone
cmp  al, ESC_KEY
jne  CheckLeft
mov  GameActive, 0
jmp  InputDone
CheckLeft :
cmp  al, LEFT_KEY
jne  CheckRight
dec  PlayerX
cmp  PlayerX, 0
jge  InputDone
mov  PlayerX, MAP_WIDTH - 1
jmp  InputDone
CheckRight :
cmp  al, RIGHT_KEY
jne  InputDone
inc  PlayerX
cmp  PlayerX, MAP_WIDTH
jl   InputDone
mov  PlayerX, 0
InputDone:
ret
CheckInput ENDP

UpdatePlayer PROC
cmp  PlayerVelocity, 0
jl   MoveUp
inc  PlayerY
jmp  CheckBottom
MoveUp:
dec  PlayerY
inc  PlayerVelocity
CheckBottom:
cmp  PlayerY, MAP_HEIGHT
jl   UpdateDone
mov  GameActive, 0
UpdateDone:
ret
UpdatePlayer ENDP

ScrollCheck PROC USES eax ebx edx
cmp  PlayerY, SCROLL_ROW
jge  ScrollDone
mov  PlayerY, SCROLL_ROW
call MapMoveUp
call MapGenerate
call EnemyRecycle
mov  eax, MapOffset
mov  edx, 0
mov  ebx, ENEMY_INTERVAL
div  ebx
cmp  edx, 0
jne  ScrollDone
call EnemyGenerate
ScrollDone :
ret
ScrollCheck ENDP

END
