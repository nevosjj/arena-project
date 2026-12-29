############################################################
## Chiamata da arenaproject:tick/skills                   ##
## Esecutore e posizione: il giocatore in guardia         ##
## Scala la durata; a 0, o alla morte, abbassa la guardia ##
############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/utility/disarm/end
scoreboard players remove @s ap.duration.utility 1
execute if score @s ap.duration.utility matches ..0 run function arenaproject:skills/list/utility/disarm/end
