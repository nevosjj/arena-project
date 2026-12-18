#############################################################
## Chiamata da arenaproject:tick/skills                    ##
## Esecutore e posizione: un giocatore rinato, con i danni ##
## inflitti ridotti (arenaproject:health/damage/weakness)  ##
## Scala la durata; a 0, o alla morte, finisce             ##
#############################################################

execute if entity @s[tag=round.dead] run return run scoreboard players reset @s ap.phoenix_egg.weakness

# Grigio cenere, dal torso
particle entity_effect{color:[0.350,0.320,0.300,1.00]} ~ ~1 ~ 0.2 0.25 0.2 0 1 force

scoreboard players remove @s ap.phoenix_egg.weakness 1
execute if score @s ap.phoenix_egg.weakness matches 1.. run return 0

# Finita
scoreboard players reset @s ap.phoenix_egg.weakness
function arenaproject:health/auxiliary/actionbar
