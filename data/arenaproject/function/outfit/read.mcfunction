##########################################################
## Chiamata da arenaproject:outfit/equip                ##
## Macro: arenaproject:outfit temp (ID)                 ##
## Aspetto del giocatore in arenaproject:outfit temp    ##
## (material, head)                                     ##
##########################################################

$data modify storage arenaproject:outfit temp set from storage arenaproject:game_memory players[{ID:$(ID)}].outfit
