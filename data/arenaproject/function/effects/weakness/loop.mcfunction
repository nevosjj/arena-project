#########################################################################
## Chiamata da arenaproject:effects/weakness/refresh, poi da sé stessa ##
## Esecutore: il giocatore indebolito                                  ##
## Consuma weakness.list: una voce ancora attiva conta nei punteggi e  ##
## torna nella lista del giocatore                                     ##
#########################################################################

execute unless data storage arenaproject:game_memory weakness.list[0] run return 0
data modify storage arenaproject:game_memory weakness.new set from storage arenaproject:game_memory weakness.list[0]
data remove storage arenaproject:game_memory weakness.list[0]

# Tick rimasti a questa voce
execute store result score @s ap.temp run compute default integer arenaproject:effects/weakness/left
execute if score @s ap.temp matches 1.. run scoreboard players operation @s ap.effect.weakened > @s ap.temp
execute if score @s ap.temp matches 1.. run scoreboard players operation @s ap.effect.weakness_next < @s ap.temp
execute if score @s ap.temp matches 1.. store result score @s ap.effect.weakness run compute entity @s integer arenaproject:effects/weakness/sum
execute if score @s ap.temp matches 1.. run function arenaproject:effects/weakness/add with storage arenaproject:game_memory weakness

function arenaproject:effects/weakness/loop
