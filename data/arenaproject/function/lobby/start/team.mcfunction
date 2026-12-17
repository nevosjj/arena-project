########################################################
## Chiamata da arenaproject:lobby/start               ##
## Esecutore: un giocatore della partita              ##
## ap.teamID dal campo team del pacchetto (solo le    ##
## custom con i team lo mandano). Senza campo resta   ##
## vuoto: ci pensa arenaproject:lobby/start/team_fill ##
########################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
function arenaproject:lobby/start/team_read with storage arenaproject:lobby temp
data remove storage arenaproject:lobby temp
