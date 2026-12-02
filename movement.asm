INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

START_X = 7
START_Y = 21
PLAYER_CHAR = '@'

.data
PlayerX DWORD START_X
PlayerY DWORD START_Y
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

END
