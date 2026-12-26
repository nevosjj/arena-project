##############################################################
## Chiamata da phoenix_egg/travel, una volta sola           ##
## Esecutore: il marker (lancio) o il giocatore (anteprima) ##
## Posizione: i piedi di chi rinascerà, sotto l'uovo        ##
##############################################################

scoreboard players reset @s ap.raycast

# Lancio: il marker va alla base dell'uovo
execute if entity @s[type=marker] run return run tp @s ~ ~1 ~

# Anteprima
function arenaproject:skills/auxiliary/destination_preview/draw
