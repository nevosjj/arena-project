################################################
## Chiamata da arenaproject:health/recap/show ##
## Macro: arenaproject:recap (id)             ##
################################################

$data modify storage arenaproject:recap data set from storage arenaproject:game_memory players[{ID:$(id)}].recap
