INCLUDE Irvine32.inc
INCLUDE gamevariables.inc
INCLUDE Macros.inc

FRAME_DELAY = 100

.data
GameActive DWORD 1
CurrScore  DWORD 0
HighScore  DWORD 0
ScoreTxt   BYTE "Score: ", 0

.code
main PROC
call Randomize
NewGame:
call MapInitialize
call PlayerInitialize
mov  GameActive, 1
GameLoop:
call CheckInput
call MapCollision
call UpdatePlayer
call ScrollCheck
call MapScore
cmp  GameActive, 0
je   EndGame
call Clrscr
call CreateMap
call DrawPlayer
call ShowScore
mov  eax, FRAME_DELAY
call Delay
jmp  GameLoop
EndGame:
call GameOverScreen
cmp  al, 'q'
je   QuitGame
cmp  al, 'Q'
je   QuitGame
jmp  NewGame
QuitGame:
call Clrscr
exit
main ENDP

ShowScore PROC USES eax edx
mov  dl, 0
mov  dh, MAP_HEIGHT
call Gotoxy
mov  edx, OFFSET ScoreTxt
call WriteString
mov  eax, CurrScore
call WriteDec
ret
ShowScore ENDP

GameOverScreen PROC
call Clrscr
mGotoxy 15, 8
mWrite "GAME OVER"
mGotoxy 15, 10
mWrite "Score: "
mov  eax, CurrScore
call WriteDec
mGotoxy 15, 11
mWrite "High Score: "
mov  eax, HighScore
call WriteDec
mGotoxy 8, 14
mWrite "Enter: play again   Q: quit"
WaitEnter:
call ReadChar
cmp  al, 0Dh
je   KeyDone
cmp  al, 'q'
je   KeyDone
cmp  al, 'Q'
je   KeyDone
jmp  WaitEnter
KeyDone:
ret
GameOverScreen ENDP

END main
