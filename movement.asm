INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

START_X = 7
START_Y = 21
PLAYER_CHAR = '@'
LEFT_KEY = 'a'
RIGHT_KEY = 'd'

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
cmp  al, LEFT_KEY
jne  CheckRight
dec  PlayerX
jmp  InputDone
CheckRight :
cmp  al, RIGHT_KEY
jne  InputDone
inc  PlayerX
InputDone :
ret
CheckInput ENDP

END
