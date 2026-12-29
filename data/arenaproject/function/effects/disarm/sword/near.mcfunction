########################################################################
## Chiamata da arenaproject:effects/disarm/tick                       ##
## Esecutore e posizione: il giocatore disarmato                      ##
## Restituisce 1 se è sopra la sua spada (il centro è mezzo blocco da ##
## terra: circa 1,1 blocchi in orizzontale)                           ##
########################################################################

return run function arenaproject:effects/disarm/sword/near_check with storage arenaproject:game_memory disarm_tick
