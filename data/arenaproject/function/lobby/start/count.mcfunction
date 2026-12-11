##########################################################
## Chiamata da arenaproject:lobby/start/verify          ##
## Macro: arenaproject:lobby temp (count = giocatori    ##
## controllati)                                         ##
## Fallisce se il pacchetto ha più giocatori di count   ##
## (c'è un elemento in posizione count)                 ##
##########################################################

data remove storage arenaproject:lobby temp
$execute if data storage nevlobby:outbox request.players[$(count)] run return fail
return 1
