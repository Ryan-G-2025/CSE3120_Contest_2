INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

FRAME_DELAY = 100

.code
main PROC
call Randomize
call MapInitialize
call PlayerInitialize
GameLoop:
call CheckInput
call Clrscr
call CreateMap
call DrawPlayer
mov  eax, FRAME_DELAY
call Delay
jmp  GameLoop
exit
main ENDP

END main
