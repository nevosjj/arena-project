#############################################################
## Chiamata da arenaproject:animation/deaths/general/start ##
## Macro: animationTemp (ID di chi uccide, 0 = nessuno)    ##
## Il suo giustiziamento, se ne ha uno                     ##
#############################################################

$data modify storage arenaproject:game_memory animationTemp.execution set from storage arenaproject:game_memory players[{ID:$(ID)}].execution
