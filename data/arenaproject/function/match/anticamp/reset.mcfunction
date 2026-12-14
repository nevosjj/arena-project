##########################################################
## Chiamata da arenaproject:health/math/incoming_damage ##
## (chi colpisce e chi subisce) ||                      ##
## arenaproject:summon/incoming_damage (chi colpisce)   ##
## || arenaproject:health/deaths/health ||              ##
## arenaproject:match/round/pause ||                    ##
## arenaproject:match/clean/skill_state                 ##
## Esecutore: il giocatore                              ##
## Azzera il conto dell'anti-camp e toglie il contorno  ##
##########################################################

scoreboard players reset @s ap.anticamp

execute unless entity @s[tag=anticamp.visible] run return 0
tag @s remove anticamp.visible
effect clear @s minecraft:glowing

