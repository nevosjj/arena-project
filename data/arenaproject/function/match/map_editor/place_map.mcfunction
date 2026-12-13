#################################################
## Chiamato da arenaproject:match/events/start ##
## Piazza la mappa chiamando la macro          ##
#################################################

# Piazziamento struttura dalla macro
$function arenaproject:match/map_list/$(mapStructure)

# Inserimento nello storage match_recorder il nome della mappa.
$data modify storage arenaproject:match_recorder actual_match.map set value "$(mapName)"