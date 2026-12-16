#########################################################
## Chiamata da arenaproject:tick/skills                ##
## Esecutore: il giocatore con "end_teleport.speed"    ##
## Scala la durata della velocità, a 0 la toglie.      ##
## Reset anche in arenaproject:match/clean/skill_state ##
#########################################################

execute unless score @s ap.end_teleport.counter matches ..0 run return run scoreboard players remove @s ap.end_teleport.counter 1

scoreboard players reset @s ap.end_teleport.counter
attribute @s minecraft:movement_speed modifier remove arenaproject:end_teleport/speed
tag @s remove end_teleport.speed
function arenaproject:health/auxiliary/actionbar
