######################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/setup || tick      ##
## Esecutore: il marker                                                             ##
## Prepara game_memory tempFreezingBreath: la forma è quella di Respiro congelante, ##
## e i calcoli sono i suoi provider (arenaproject:skills/freeze_breath/*)           ##
## Chi la chiama toglie lo storage alla fine                                        ##
######################################################################################

data modify storage arenaproject:game_memory tempFreezingBreath set from entity @s data.shape
data modify storage arenaproject:game_memory tempFreezingBreath.distance set from entity @s data.distance
data modify storage arenaproject:game_memory tempFreezingBreath.blockedReduction set from entity @s data.blockedReduction
data modify storage arenaproject:game_memory tempFreezingBreath.blockedAt set from entity @s data.blockedAt
data modify storage arenaproject:game_memory tempFreezingBreath.duration set from entity @s data.duration
data modify storage arenaproject:game_memory tempFreezingBreath.refresh set from entity @s data.refresh
data modify storage arenaproject:game_memory tempFreezingBreath.k set value 0
data modify storage arenaproject:game_memory tempFreezingBreath.steps set compute default integer arenaproject:skills/freeze_breath/steps
