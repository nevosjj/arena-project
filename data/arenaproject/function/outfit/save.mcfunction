##########################################################
## Chiamata da arenaproject:outfit/setup                ##
## Macro: arenaproject:outfit temp (ID)                 ##
## Copia temp (material, head) nella memoria del        ##
## giocatore                                            ##
##########################################################

$data modify storage arenaproject:game_memory players[{ID:$(ID)}].outfit.material set from storage arenaproject:outfit temp.material
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].outfit.head set from storage arenaproject:outfit temp.head
