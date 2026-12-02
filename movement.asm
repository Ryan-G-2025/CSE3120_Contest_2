INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

START_X = 7
START_Y = 21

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

END
