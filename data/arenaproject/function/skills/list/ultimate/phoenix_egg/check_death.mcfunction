#################################################################
## Chiamata da arenaproject:health/math/incoming_damage        ##
## Esecutore e posizione: un giocatore appena arrivato a 0 di  ##
## vita, prima di arenaproject:health/deaths/health            ##
## Se ha un uovo parte la rinascita, e con round.dead la morte ##
## normale si salta. Comandi admin e morti vanilla chiamano    ##
## direttamente health/deaths/health: l'uovo non li ferma      ##
#################################################################

execute store result storage arenaproject:game_memory phoenix.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/ultimate/phoenix_egg/find with storage arenaproject:game_memory phoenix
data remove storage arenaproject:game_memory phoenix
