#######################################################
## Chiamata da arenaproject:effects/weakness/refresh ##
## Macro: arenaproject:game_memory weakness (ID)     ##
## Sposta le voci del giocatore in weakness.list:    ##
## weakness/loop rimette quelle ancora attive        ##
#######################################################

$data modify storage arenaproject:game_memory weakness.list set from storage arenaproject:game_memory players[{ID:$(ID)}].weakness
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].weakness set value []
