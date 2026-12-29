#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## Favore Stellare: il marker dell'abilità serve solo a    ##
## passare i dati, poi si toglie                           ##
#############################################################

function arenaproject:skills/list/support/stellar_favor/setup with entity @e[type=marker,tag=stellar_favor.marker,distance=..2,limit=1,sort=nearest] data
kill @e[type=marker,tag=stellar_favor.marker,distance=..2,limit=1,sort=nearest]
