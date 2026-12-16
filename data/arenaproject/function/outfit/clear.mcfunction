##########################################################
## Chiamata da arenaproject:match/intro/start,          ##
## match/start, match/round/new|end_selection           ##
## Esecutore: un giocatore della partita                ##
## Svuota l'inventario e rimette armatura e testa.      ##
## In partita si usa questa al posto di clear: clear    ##
## toglie anche gli slot dell'armatura. A fine partita  ##
## invece clear in match/end/player (via tutto)         ##
##########################################################

clear @s
function arenaproject:outfit/equip
