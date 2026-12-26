##########################################################
## Chiamata da arenaproject:match/overtime/start        ##
## (with storage arenaproject:sky map)                  ##
## In un secondo il cielo diventa rosso, con la polvere ##
## nell'aria, e resta così fino a sky/overtime/stop     ##
##########################################################

data modify storage arenaproject:sky red set value 1b
$time of arenaproject:sky set $(overtime)
time of arenaproject:sky rate 1
time of arenaproject:sky resume
