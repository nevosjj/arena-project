##########################################################
## Chiamata da arenaproject:lobby/start/verify          ##
## Esecutore: giocatore con il tag nevlobby.handoff     ##
## Prepara il suo pid per il controllo nel pacchetto    ##
##########################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
function arenaproject:lobby/start/pid_check with storage arenaproject:lobby temp
data remove storage arenaproject:lobby temp
