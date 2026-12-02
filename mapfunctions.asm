INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

.data

;map settings and variables
MAP_WIDTH = 40
MAP_HEIGHT = 25

MapOffset DWORD 0
PlatformCount DWORD 0 


;platforms and enemy stuff
MAX_PLATFORMS = 10
PLATFORM_WIDTH = 5
MAX_ENEMIES = 3

PlatformX DWORD MAX_PLATFORMS DUP(0)
PlatformY DWORD MAX_PLATFORMS DUP(0)

EnemyX DWORD MAX_ENEMIES DUP(0)
EnemyY DWORD MAX_ENEMIES DUP(0)


.code

;map initialize
MapInitialize PROC
;reset vars
  mov MapOffset, 0
  mov PlatformCount, 5
  mov EnemyCount, 0

;platform initial position
  mov PlatformX[0], 5
  mov PlatformY[0], 22
  mov PlatformX[4], 15
  mov PlatformY[4], 18
  mov PlatformX[8], 25
  mov PlatformX[8], 14
  mov PlatformX[12], 10
  mov PlatformX[12], 10
  mov PlatformX[16], 20
  mov PlatformX[16], 6

  ret
MapInitialize ENDP



;map drawing
CreateMap PROC
  ;create platforms
  mov ecx, PlatformCount
  mov esi, 0

CreatePlatforms:
  cmp ecx, 0
  je DrawEnemies
  mov dh, BYTE PTR PlatformY[esi]
  mov dl, BYTE PTR PlatformX[esi]
  call Gotoxy

  ;create a platform
  mov al, '-'
  call WriteChar
  call WriteChar
  call WriteChar
  call WriteChar

  ;move next
  add esi, 4
  dec ecx
  jmp CreatePlatforms

;creating enemies
Create enemies: 
  mov ecx, EnemyCount
  mov esi, 0

CreateEnemyLoop: 
  cmp ecx, 0
  je MapDrawDone
  mov dh, BYTE PTR EnemyY[esi]
  mov dl, BYTE PTR EnemyX[esi]
  call Gotoxy

;create the enemy
  mov al, '&'
  call WriteChar
  add esi, 4
  dec ecx
  jmp CreateEnemyLoop

;all done
CreateMapDone:
  ret

CreateMap ENDP





;move the map up


;platform/map generation


;make enemies


;collision


;score
