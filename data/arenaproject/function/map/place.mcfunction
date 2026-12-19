##############################################
## Chiamata da arenaproject:match/intro/end ##
## Piazza la mappa chiamando la macro       ##
##############################################

# Piazziamento struttura dalla macro
$function arenaproject:map/list/$(mapStructure)

# Inserimento nello storage match_recorder il nome della mappa.
$data modify storage arenaproject:match_recorder actual_match.map set value "$(mapName)"