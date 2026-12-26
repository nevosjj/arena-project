####################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/     ##
## travel, una volta sola                                         ##
## Esecutore: il marker (lancio) o il giocatore (anteprima)       ##
## Posizione: i piedi all'arrivo                                  ##
####################################################################

# Lancio: il marker va all'arrivo (al busto), poi ci pensa end
execute if entity @s[type=marker] run return run tp @s ~ ~1 ~

# Anteprima
function arenaproject:skills/auxiliary/destination_preview/draw
