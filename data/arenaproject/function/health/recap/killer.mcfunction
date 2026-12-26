##########################################################
## Chiamata da arenaproject:health/recap/hit (vita a 0) ##
## Macro: arenaproject:game_memory recap (ID, who, how) ##
##########################################################

$data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.killer set value {who:"$(who)",how:"$(how)"}
