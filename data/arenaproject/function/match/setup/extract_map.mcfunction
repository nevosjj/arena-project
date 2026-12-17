#######################################################
## Chiamata da arenaproject:match/setup/extract_info ##
## Macro: arenaproject:map_data current (pick, 1..n, ##
## contato dalla fine della lista)                   ##
## Copia la mappa scelta in arenaproject:map_data    ##
## current e toglie i campi di lavoro                ##
#######################################################

$data modify storage arenaproject:map_data current merge from storage arenaproject:map_data list[-$(pick)]
data remove storage arenaproject:map_data current.count
data remove storage arenaproject:map_data current.pick
