###########################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/hit                      ##
## Macro: arenaproject:game_memory fangs (ID dell'attaccante)                            ##
## targetSource = dati salvati da arenaproject:skills/list/offensive/crimson_fangs/setup ##
## Danno crescente: power = primo valore di powers, che poi si toglie (l'ultimo resta,   ##
## è il massimo). Riattivandola setup rimette la lista intera                            ##
###########################################################################################

$data modify storage arenaproject:game_memory targetSource set from storage arenaproject:game_memory players[{ID:$(ID)}].fangs
data modify storage arenaproject:game_memory targetSource.power set from storage arenaproject:game_memory targetSource.powers[0]
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].fangs.powers[1] run data remove storage arenaproject:game_memory players[{ID:$(ID)}].fangs.powers[0]
