############################################################################
## Chiamata da arenaproject:health/recap/hit (colpo di spada)             ##
## Macro: arenaproject:game_memory recap (dealer = ap.ID di chi colpisce) ##
############################################################################

$data modify storage arenaproject:game_memory recap.who set from storage arenaproject:game_memory players[{ID:$(dealer)}].username
