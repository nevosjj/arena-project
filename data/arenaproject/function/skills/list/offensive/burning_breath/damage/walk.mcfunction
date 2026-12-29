###############################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/damage/sweep e da sé stessa ##
## Esecutore e posizione: il marker | Rotazione: il cono                                     ##
## Un passo lungo l'asse del cono, fino a steps                                              ##
###############################################################################################

data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/freeze_breath/next_k
data modify storage arenaproject:game_memory tempFreezingBreath.z set compute default float arenaproject:skills/burning_breath/z
data modify storage arenaproject:game_memory tempFreezingBreath.range set compute default float arenaproject:skills/freeze_breath/range

execute unless data storage arenaproject:game_memory tempFreezingBreath.blocked if predicate arenaproject:skills/burning_breath/behind_wall run function arenaproject:skills/list/offensive/burning_breath/damage/weaken
function arenaproject:skills/list/offensive/burning_breath/damage/step with storage arenaproject:game_memory tempFreezingBreath

# Caso base: k >= steps
execute if predicate arenaproject:skills/freeze_breath/finished run return 0
function arenaproject:skills/list/offensive/burning_breath/damage/walk
