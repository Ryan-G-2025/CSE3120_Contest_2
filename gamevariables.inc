;all the map stuff
MAP_WIDTH = 40
MAP_HEIGHT = 25
MAP_PLATFORMS = 10
PLATFORM_WIDTH = 5
MAX_ENEMIES = 3
EXTERNDEF MapOffset:DWORD
EXTERNDEF PlatformCount:DWORD
EXTERNDEF EnemyCount:DWORD
EXTERNDEF PlatformX:DWORD
EXTERNDEF PlatformY:DWORD
EXTERNDEF EnemyX:DWORD
EXTERNDEF EnemyY:DWORD

;player stuff
JUMP_VELOCITY = -7
EXTERNDEF PlayerX:DWORD
EXTERNDEF PlayerY:DWORD
EXTERNDEF PlayerVelocity:DWORD

;game stuff
EXTERNDEF GameActive:DWORD

;score
EXTERNDEF CurrScore:DWORD
EXTERNDEF HighScore:DWORD

;procedures
MapInitialize PROTO
CreateMap PROTO
MapMoveUp PROTO
MapGenerate PROTO
EnemyGenerate PROTO
MapCollision PROTO
MapScore PROTO
PlayerInitialize PROTO
DrawPlayer PROTO
CheckInput PROTO
UpdatePlayer PROTO
ScrollCheck PROTO
EnemyRecycle PROTO
