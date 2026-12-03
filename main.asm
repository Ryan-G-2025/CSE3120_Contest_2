INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

FRAME_DELAY = 100

.data
GameActive DWORD 1
CurrScore  DWORD 0
HighScore  DWORD 0

.code
main PROC
call Randomize
call MapInitialize
call PlayerInitialize
mov  GameActive, 1
GameLoop:
call CheckInput
call MapCollision
call UpdatePlayer
call ScrollCheck
cmp  GameActive, 0
je   EndGame
call Clrscr
call CreateMap
call DrawPlayer
mov  eax, FRAME_DELAY
call Delay
jmp  GameLoop
EndGame :
call Clrscr
exit
main ENDP
END main
