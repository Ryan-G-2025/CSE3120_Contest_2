INCLUDE Irvine32.inc
INCLUDE gamevariables.inc

.data
MapOffset     DWORD 0
PlatformCount DWORD 0
EnemyCount    DWORD 0
PlatformX     DWORD MAP_PLATFORMS DUP(0)
PlatformY     DWORD MAP_PLATFORMS DUP(0)
EnemyX        DWORD MAX_ENEMIES DUP(0)
EnemyY        DWORD MAX_ENEMIES DUP(0)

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
  mov PlatformY[8], 14
  mov PlatformX[12], 10
  mov PlatformY[12], 10
  mov PlatformX[16], 20
  mov PlatformY[16], 6

  ret
MapInitialize ENDP



;map drawing
CreateMap PROC
  push esi

  ;create platforms
  mov ecx, PlatformCount
  mov esi, 0

CreatePlatforms:
  cmp ecx, 0
  je CreateEnemies
  cmp PlatformY[esi], 0
  jl SkipPlatform
  mov dh, BYTE PTR PlatformY[esi]
  mov dl, BYTE PTR PlatformX[esi]
  call Gotoxy

  ;create a platform
  mov al, '-'
  call WriteChar
  call WriteChar
  call WriteChar
  call WriteChar
  call WriteChar

SkipPlatform:
  ;move next
  add esi, 4
  dec ecx
  jmp CreatePlatforms

;creating enemies
CreateEnemies: 
  mov ecx, EnemyCount
  mov esi, 0

CreateEnemyLoop: 
  cmp ecx, 0
  je CreateMapDone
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
  pop esi
  ret

CreateMap ENDP


;move the map up
MapMoveUp PROC
  push esi
;move platforms 
  mov ecx, PlatformCount
  mov esi, 0

MovePlatforms:
;move platforms
  cmp ecx, 0
  je MoveEnemies
  add PlatformY[esi], 1
;next platform
  add esi, 4
  dec ecx
  jmp MovePlatforms

MoveEnemies:
;move enemies
  mov ecx, EnemyCount
  mov esi, 0

MoveEnemyLoop:
  cmp ecx, 0
  je MapMoveDone
;move enemies
  add EnemyY[esi], 1
;next enemy
  add esi, 4
  dec ecx
  jmp MoveEnemyLoop

;track map movement
MapMoveDone:
  add MapOffset, 1
  pop esi
  ret
MapMoveUp ENDP


;platform/map generation
MapGenerate PROC
;pushing registers
  push eax
  push ebx
  push ecx
  push esi
;check platforms
  mov ecx, PlatformCount
  mov esi, 0

GenerateLoop:
  cmp ecx, 0
  je GenerateDone
;check platform is gone
  cmp PlatformY[esi], MAP_HEIGHT
  jl NextPlatform
;make new random x position
  mov eax, MAP_WIDTH - PLATFORM_WIDTH
  call RandomRange
  mov PlatformX[esi], eax
;find highest platform
  mov ebx, MAP_HEIGHT
  push ecx
  push esi
  mov ecx, PlatformCount
  mov esi, 0

FindHighest: 
  cmp ecx, 0
  je HighestFound
  mov eax, PlatformY[esi]
  cmp eax, ebx
  jge CheckNext

  mov ebx, eax

CheckNext:
  add esi, 4
  dec ecx
  jmp FindHighest

HighestFound:
  pop esi
  pop ecx
;make new highest
  sub ebx, 4
  mov PlatformY[esi], ebx

NextPlatform:
  add esi, 4
  dec ecx
  jmp GenerateLoop
GenerateDone:
  pop esi
  pop ecx
  pop ebx
  pop eax
  ret
MapGenerate ENDP

;make enemies
EnemyGenerate PROC
  push eax
  push ebx
;check if room for enemy
  mov eax, EnemyCount
  cmp eax, MAX_ENEMIES
  jge EnemyGenerateDone
;get array index
  mov ebx, EnemyCount
  shl ebx, 2
;make random x position
  mov eax, MAP_WIDTH
  call RandomRange
  mov EnemyX[ebx], eax
;start enemy at top row
  mov EnemyY[ebx], 0
;inc enemy count
  inc EnemyCount

EnemyGenerateDone:
  pop ebx
  pop eax
  ret
EnemyGenerate endp

;collision
MapCollision PROC
  push eax
  push ebx
  push ecx
  push esi
;check if player falling
  cmp PlayerVelocity, 0
  jl CheckEnemies
;check platform collision
  mov ecx, PlatformCount
  mov esi, 0

PlatformCollision:
  cmp ecx, 0
  je CheckEnemies
;check if player above
  mov eax, PlayerY
  inc eax
  cmp eax, PlatformY[esi]
  jne NextPlatform
;check player x
  mov eax, PlayerX
  cmp eax, PlatformX[esi]
  jl NextPlatform
;check platform right
  mov ebx, PlatformX[esi]
  add ebx, PLATFORM_WIDTH
  cmp eax, ebx
  jge NextPlatform
;player on platform
  mov PlayerVelocity, JUMP_VELOCITY
  jmp CheckEnemies

NextPlatform:
  add esi, 4
  dec ecx
  jmp PlatformCollision

CheckEnemies:
  mov ecx, EnemyCount
  mov esi, 0

EnemyCollision:
  cmp ecx, 0
  je CollisionDone
;check enemy x
  mov eax, PlayerX
  cmp eax, EnemyX[esi]
  jne NextEnemy
;check enemy y
  mov eax, PlayerY
  cmp eax, EnemyY[esi]
  jne NextEnemy
;player hit enemy
  mov GameActive, 0
  jmp CollisionDone

NextEnemy:
  add esi, 4
  dec ecx
  jmp EnemyCollision

CollisionDone:
  pop esi
  pop ecx
  pop ebx
  pop eax
  ret
MapCollision ENDP

;score
MapScore PROC
  push eax
;update curr score
  mov eax, MapOffset
  mov CurrScore, eax
;check high score
  cmp eax, HighScore
  jle ScoreDone
;update high score
  mov HighScore, eax

ScoreDone:
  pop eax 
  ret
MapScore ENDP

;recycle enemies that left the screen
EnemyRecycle PROC
  push eax
  push ecx
  push esi
  mov ecx, EnemyCount
  mov esi, 0

RecycleLoop:
  cmp ecx, 0
  je RecycleDone
  cmp EnemyY[esi], MAP_HEIGHT
  jl RecycleNext
  mov EnemyY[esi], 0
  mov eax, MAP_WIDTH
  call RandomRange
  mov EnemyX[esi], eax

RecycleNext:
  add esi, 4
  dec ecx
  jmp RecycleLoop
RecycleDone:
  pop esi
  pop ecx
  pop eax
  ret
EnemyRecycle ENDP

END
