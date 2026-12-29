#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## Canzone del Potere: il marker dell'abilità serve solo a ##
## passare i dati, poi si toglie                           ##
#############################################################

function arenaproject:skills/list/support/power_song/setup with entity @e[type=marker,tag=power_song.marker,distance=..2,limit=1,sort=nearest] data
kill @e[type=marker,tag=power_song.marker,distance=..2,limit=1,sort=nearest]
