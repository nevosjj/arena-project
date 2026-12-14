########################################################
## Chiamata da arenaproject:match/overtime/ring/start ##
## Macro: arenaproject:game_memory ring (i)           ##
## Punto i della mappa: x e z in game_memory ring     ##
########################################################

$data modify storage arenaproject:game_memory ring merge from storage arenaproject:map_data/1v1 temporary.ring_centers[$(i)]
