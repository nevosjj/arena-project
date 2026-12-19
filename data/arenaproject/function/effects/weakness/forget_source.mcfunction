###########################################################
## Chiamata da arenaproject:effects/weakness/renew       ##
## Macro: arenaproject:game_memory weakness (ID, source) ##
###########################################################

$data remove storage arenaproject:game_memory players[{ID:$(ID)}].weakness[{source:"$(source)"}]
