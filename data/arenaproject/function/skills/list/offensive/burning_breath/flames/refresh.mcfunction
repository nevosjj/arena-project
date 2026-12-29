#######################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/tick e da sé stessa ##
## Esecutore e posizione: il marker | Rotazione: il cono                             ##
## Tiene viva la spirale: a ogni tick ridisegna un punto ogni refresh (10),          ##
## quindi tutti in 10 tick. Fuoco dove è già acceso, cenere più avanti               ##
#######################################################################################

data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/burning_breath/refresh_next
execute if predicate arenaproject:skills/burning_breath/beyond run return 0

function arenaproject:skills/list/offensive/burning_breath/point
execute if predicate arenaproject:skills/burning_breath/is_lit run function arenaproject:skills/list/offensive/burning_breath/draw/flame with storage arenaproject:game_memory tempFreezingBreath
execute unless predicate arenaproject:skills/burning_breath/is_lit run function arenaproject:skills/list/offensive/burning_breath/draw/ash with storage arenaproject:game_memory tempFreezingBreath
function arenaproject:skills/list/offensive/burning_breath/flames/refresh
