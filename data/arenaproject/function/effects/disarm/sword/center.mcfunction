########################################################################
## Chiamata da arenaproject:effects/disarm/sword/launch               ##
## Macro: arenaproject:game_memory disarm_sword (yaw)                 ##
## Porta il marker dalla punta al centro della spada inclinata di 10° ##
########################################################################

$execute as @e[type=marker,tag=disarm.spot,limit=1] at @s rotated $(yaw) 10 run tp @s ^ ^0.68 ^
