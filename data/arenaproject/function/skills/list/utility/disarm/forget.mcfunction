###############################################################
## Chiamata da arenaproject:skills/list/utility/disarm/clear ##
## Macro: arenaproject:game_memory disarm_clear (ID)         ##
###############################################################

$data remove storage arenaproject:game_memory players[{ID:$(ID)}].disarm
