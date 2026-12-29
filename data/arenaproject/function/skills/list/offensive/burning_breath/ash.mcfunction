########################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/setup e da sé stessa ##
## Esecutore e posizione: il marker | Rotazione: il cono                              ##
## Tutta la spirale di cenere, un punto a chiamata                                    ##
########################################################################################

data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/freeze_breath/next_k
function arenaproject:skills/list/offensive/burning_breath/point
function arenaproject:skills/list/offensive/burning_breath/draw/ash with storage arenaproject:game_memory tempFreezingBreath
function arenaproject:skills/list/offensive/burning_breath/find_wall with storage arenaproject:game_memory tempFreezingBreath

# Caso base: k >= steps
execute if predicate arenaproject:skills/freeze_breath/finished run return 0
function arenaproject:skills/list/offensive/burning_breath/ash
