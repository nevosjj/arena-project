##########################################################
## Chiamata da arenaproject:lobby/result/winner         ##
## Macro: arenaproject:lobby temp (pid)                 ##
## winner:1b per quel pid nel pacchetto di risultato    ##
##########################################################

$data modify storage nevlobby:inbox result.players[{pid:$(pid)}].winner set value 1b
