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


;map drawing


;move the map up


;platform/map generation


;make enemies


;collision


;score
