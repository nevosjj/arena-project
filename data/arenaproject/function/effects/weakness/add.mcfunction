#####################################################
## Chiamata da arenaproject:effects/weakness/apply ##
## Macro: arenaproject:game_memory weakness (ID)   ##
#####################################################

$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].weakness run data modify storage arenaproject:game_memory players[{ID:$(ID)}].weakness set value []
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].weakness append from storage arenaproject:game_memory weakness.new
