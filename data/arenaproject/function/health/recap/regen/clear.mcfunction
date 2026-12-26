###################################################################
## Chiamata da arenaproject:health/regeneration/add (pool vuota) ##
## Macro: arenaproject:game_memory recap_heal (ID)               ##
## Toglie la coda rimasta da una pool già finita o persa         ##
###################################################################

$data remove storage arenaproject:game_memory players[{ID:$(ID)}].regen
