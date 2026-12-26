######################################################################
## Chiamata da arenaproject:health/recap/rows ||                    ##
## arenaproject:recording/recap/sort, e da sé stessa                ##
## Esecutore: un giocatore. ap.temp = danno più alto finora, ap.temp2 = ##
## danno della voce scan[0]. La voce più alta finisce in pick       ##
######################################################################

execute store result score @s ap.temp2 run data get storage arenaproject:recap scan[0].damage
execute if score @s ap.temp2 > @s ap.temp run data modify storage arenaproject:recap pick set from storage arenaproject:recap scan[0]
scoreboard players operation @s ap.temp > @s ap.temp2
data remove storage arenaproject:recap scan[0]
execute if data storage arenaproject:recap scan[0] run function arenaproject:health/recap/scan
