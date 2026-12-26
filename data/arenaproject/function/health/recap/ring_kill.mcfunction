###########################################################
## Chiamata da arenaproject:health/recap/ring (vita a 0) ##
## Macro: arenaproject:game_memory recap (ID)            ##
## Ucciso dall'anello: nessun giocatore da nominare      ##
###########################################################

$data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.killer set value {ring:1b}
