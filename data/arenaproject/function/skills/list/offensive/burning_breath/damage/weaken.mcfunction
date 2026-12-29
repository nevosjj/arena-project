###############################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/damage/walk ##
## Da qui in poi il cono è dietro un muro: danno e ustione ridotti           ##
###############################################################################

data modify storage arenaproject:game_memory tempFreezingBreath.blocked set value 1b
data modify storage arenaproject:game_memory targetSource.power set from storage arenaproject:game_memory tempFreezingBreath.powerDown
data modify storage arenaproject:game_memory targetSource.healCut set from storage arenaproject:game_memory tempFreezingBreath.healCutDown
