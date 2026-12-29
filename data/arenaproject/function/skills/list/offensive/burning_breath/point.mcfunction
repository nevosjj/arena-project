#########################################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/ash || flames/front || flames/refresh ##
## Punto k della spirale, in coordinate locali del marker (x, y, z)                                    ##
#########################################################################################################

data modify storage arenaproject:game_memory tempFreezingBreath.x set compute default float arenaproject:skills/freeze_breath/x
data modify storage arenaproject:game_memory tempFreezingBreath.y set compute default float arenaproject:skills/freeze_breath/y
data modify storage arenaproject:game_memory tempFreezingBreath.z set compute default float arenaproject:skills/burning_breath/z
