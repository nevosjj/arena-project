##########################################################
## Chiamata da arenaproject:lobby/result                ##
## Macro: arenaproject:lobby match (winner = team)      ##
## winner:1b a tutti i giocatori di quel team nel       ##
## pacchetto di risultato                               ##
##########################################################

$data modify storage nevlobby:inbox result.players[{team:$(winner)}].winner set value 1b
