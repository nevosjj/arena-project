#############################################################
## Chiamata da arenaproject:lobby/start                    ##
## Riesce se la dimensione arenaproject:world esiste: una  ##
## dimensione nuova compare solo dopo il riavvio del mondo ##
#############################################################

execute in arenaproject:world run return 1
return fail
