##################################################################
## Chiamata da arenaproject:skills/activations/flow/marker      ##
## Esecutore e posizione: il caster                             ##
## Disarmo: il marker dell'abilità serve solo a passare i dati, ##
## poi si toglie                                                ##
##################################################################

function arenaproject:skills/list/utility/disarm/setup with entity @e[type=marker,tag=disarm.marker,distance=..2,limit=1,sort=nearest] data
kill @e[type=marker,tag=disarm.marker,distance=..2,limit=1,sort=nearest]
