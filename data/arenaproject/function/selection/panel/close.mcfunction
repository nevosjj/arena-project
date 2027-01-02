#######################################################
## Chiamata da arenaproject:selection/dialog/release ##
## || arenaproject:match/end/player                  ##
## Esecutore: il giocatore che ha chiuso il dialog   ##
#######################################################

execute store result storage arenaproject:selection panel.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:selection/panel/remove with storage arenaproject:selection panel
data remove storage arenaproject:selection panel
