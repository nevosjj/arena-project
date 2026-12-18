##############################################################
## Chiamata da arenaproject:skills/auxiliary/charging/route ##
## Esecutore e posizione: il giocatore che carica           ##
## Macro: arenaproject:game_memory charging (ID, to)        ##
##############################################################

$function arenaproject:skills/auxiliary/charging/$(to) with storage arenaproject:game_memory players[{ID:$(ID)}].charging
