#############################################################
## Chiamata da arenaproject:lobby/setup                    ##
## Cielo della presentazione: notte con le stelle, ferma.  ##
## Il cielo è un punto della timeline arenaproject:sky,    ##
## scelto spostando il suo orologio (tabella dei tratti in ##
## documentation, sezione 14)                              ##
#############################################################

data remove storage arenaproject:sky map
data remove storage arenaproject:sky red
data remove storage arenaproject:sky victory
time of arenaproject:sky set 0
time of arenaproject:sky rate 1
time of arenaproject:sky pause
