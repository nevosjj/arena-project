########################################################
## Chiamata da arenaproject:match/overtime/stop       ##
## (with storage arenaproject:sky map)                ##
## Il cielo torna quello della mappa in 2 secondi.    ##
## Senza overtime in corso, o a partita vinta: niente ##
########################################################

execute unless data storage arenaproject:sky red run return 0
data remove storage arenaproject:sky red

$time of arenaproject:sky set $(calm)
time of arenaproject:sky rate 1
time of arenaproject:sky resume
