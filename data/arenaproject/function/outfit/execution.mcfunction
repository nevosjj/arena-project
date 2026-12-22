#############################################################
## Chiamata da arenaproject:lobby/start/prefs              ##
## Esecutore: un giocatore della partita                   ##
## Legge: arenaproject:lobby temp.cosmetics.execution (dal ##
## pacchetto di richiesta, se il giocatore ne ha uno)      ##
## Scrive game_memory players[{ID}].execution: il suo      ##
## giustiziamento, usato quando uccide (animation/deaths/  ##
## general/read). Senza: vale "standard"                   ##
#############################################################

execute unless data storage arenaproject:lobby temp.cosmetics.execution run return 0
data modify storage arenaproject:outfit temp set value {}
data modify storage arenaproject:outfit temp.execution set from storage arenaproject:lobby temp.cosmetics.execution
execute store result storage arenaproject:outfit temp.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:outfit/execution_save with storage arenaproject:outfit temp
data remove storage arenaproject:outfit temp
