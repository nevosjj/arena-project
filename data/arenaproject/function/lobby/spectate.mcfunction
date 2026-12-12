##########################################################
## Chiamata da nevlobby:match/call_spectate (API        ##
## spectate)                                            ##
## Esecutore: il giocatore che guarda la partita        ##
## Modalità spettatore e tp sul punto spectate della    ##
## mappa (arenaproject:map_data/1v1 temporary)          ##
##########################################################

gamemode spectator @s
function arenaproject:lobby/spectate_tp with storage arenaproject:map_data/1v1 temporary
