##########################################################
## Chiamata da arenaproject:lobby/result                ##
## Esecutore: giocatore in_game con il tag game.winner  ##
## Segna winner:1b sul suo pid nel risultato            ##
##########################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
function arenaproject:lobby/result/winner_set with storage arenaproject:lobby temp
data remove storage arenaproject:lobby temp
