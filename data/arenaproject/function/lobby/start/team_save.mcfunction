##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## Esecutore: un giocatore della partita                ##
## Scrive il suo ap.teamID nel campo team del pacchetto ##
## (poi copiato in arenaproject:lobby match.players)    ##
##########################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
execute store result storage arenaproject:lobby temp.team int 1 run scoreboard players get @s ap.teamID
function arenaproject:lobby/start/team_write with storage arenaproject:lobby temp
data remove storage arenaproject:lobby temp
