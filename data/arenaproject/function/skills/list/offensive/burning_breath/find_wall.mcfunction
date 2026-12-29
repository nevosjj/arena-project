#######################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/ash ##
## Macro: z (distanza dal marker sull'asse del cono)                 ##
## Salva in blockedAt il primo punto dentro un blocco                ##
#######################################################################

$execute unless data storage arenaproject:game_memory tempFreezingBreath.blockedAt positioned ^ ^ ^$(z) unless block ~ ~ ~ air run data modify storage arenaproject:game_memory tempFreezingBreath.blockedAt set from storage arenaproject:game_memory tempFreezingBreath.k
