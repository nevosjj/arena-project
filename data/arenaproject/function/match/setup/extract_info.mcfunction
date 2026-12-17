#############################################################################
## Chiamata da arenaproject:lobby/setup                                    ##
## Macro: arenaproject:map_data current (count = mappe                     ##
## della modalità)                                                         ##
## Sceglie una mappa a caso in arenaproject:map_data                       ##
## list e la copia in arenaproject:map_data current                        ##
#############################################################################

$execute store result storage arenaproject:map_data current.pick int 1 run random value 1..$(count)
function arenaproject:match/setup/extract_map with storage arenaproject:map_data current
