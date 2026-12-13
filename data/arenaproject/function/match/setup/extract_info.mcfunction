#############################################################################
## Chiamata da arenaproject:lobby/setup                                    ##
## Macro: storage arenaproject:map_data/1v1 temporary (mapIndex)           ##
## Copia i dati della mappa scelta in arenaproject:map_data/1v1 temporary. ##
#############################################################################

# Estrazione dei dati nella temporary di arenaproject:map_data/1v1 (1v1)
$data modify storage arenaproject:map_data/1v1 temporary merge from storage arenaproject:map_data/1v1 list[0].map[$(mapIndex)]
