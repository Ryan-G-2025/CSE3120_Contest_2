;all the map stuff
MAP_WIDTH = 40
MAP_HEIGHT = 25
MAP_PLATFORMS = 10
PLATFORM_WIDTH = 5
MAX_ENEMIES = 3
EXTERN MapOffset:DWORD
EXTERN PlatformCount:DWORD
EXTERN EnemyCount:DWORD
EXTERN PlatformX:DWORD
EXTERN PlatformY:DWORD
EXTERN EnemyX:DWORD
EXTERN EnemyY:DWORD

;player stuff
EXTERN PlayerX:DWORD
EXTERN PlayerY:DWORD
EXTERN PlayerVelocity:DWORD

;game stuff
EXTERN GameActive:DWORD

;score
EXTERN CurrScore:DWORD
EXTERN HighScore:DWORD

;procedures
MapInitialize PROTO
CreateMap PROTO
MapMoveUp PROTO
PlayerInitialize PROTO
DrawPlayer PROTO
