###########################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/hit                      ##
## Macro: arenaproject:game_memory fangs (ID dell'attaccante)                            ##
## targetSource = dati salvati da arenaproject:skills/list/offensive/crimson_fangs/setup ##
###########################################################################################

$data modify storage arenaproject:game_memory targetSource set from storage arenaproject:game_memory players[{ID:$(ID)}].fangs
