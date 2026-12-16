##########################################################
## Chiamata da arenaproject:outfit/clear                ##
## Esecutore: un giocatore della partita                ##
## Mette armatura e testa dalla sua memoria             ##
## (game_memory players[{ID}].outfit). Senza outfit in  ##
## memoria non fa niente                                ##
##########################################################

execute store result storage arenaproject:outfit temp.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:outfit/read with storage arenaproject:outfit temp
execute if data storage arenaproject:outfit temp.material run function arenaproject:outfit/give with storage arenaproject:outfit temp
data remove storage arenaproject:outfit temp
