##########################################################
## Chiamata da arenaproject:selection/dialog/show       ##
## Esecutore: il giocatore che ha un dialog aperto      ##
## Pannello scuro davanti agli occhi, dietro al dialog: ##
## nasconde la mappa. Resta uno solo per giocatore,     ##
## anche cambiando pagina. Lo toglie panel/close        ##
##########################################################

execute store result storage arenaproject:selection panel.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:selection/panel/create with storage arenaproject:selection panel
data remove storage arenaproject:selection panel
