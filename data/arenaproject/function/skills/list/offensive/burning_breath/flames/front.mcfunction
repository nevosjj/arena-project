#######################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/tick e da sé stessa ##
## Esecutore e posizione: il marker | Rotazione: il cono                             ##
## Accende i punti nuovi di questo tick: da k (già accesi) fino a lit                ##
#######################################################################################

execute if predicate arenaproject:skills/burning_breath/front_done run return 0

data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/freeze_breath/next_k
function arenaproject:skills/list/offensive/burning_breath/point
function arenaproject:skills/list/offensive/burning_breath/draw/front with storage arenaproject:game_memory tempFreezingBreath
function arenaproject:skills/list/offensive/burning_breath/flames/front
