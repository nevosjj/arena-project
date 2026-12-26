##########################################################
## Chiamata da arenaproject:map/list/<mappa>            ##
## La notte della presentazione si apre sul cielo della ##
## mappa in 3 secondi. Argomenti: i tratti della mappa  ##
## nella timeline (open, normal, overtime, calm)        ##
##########################################################

$data modify storage arenaproject:sky map set value {normal:$(normal),overtime:$(overtime),calm:$(calm)}
$time of arenaproject:sky set $(open)
time of arenaproject:sky rate 1
time of arenaproject:sky resume
