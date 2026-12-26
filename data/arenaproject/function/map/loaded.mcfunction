#######################################################
## Chiamata da arenaproject:lobby/start              ##
## Riesce se i chunk della mappa sono caricati (gli  ##
## angoli bastano). Dopo map/load serve qualche tick ##
#######################################################

execute in arenaproject:world if loaded -25 20 -25 if loaded 27 20 26 if loaded -25 20 26 if loaded 27 20 -25 run return 1
return fail
