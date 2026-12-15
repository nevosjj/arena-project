##########################################################
## Chiamata da arenaproject:match/stand/tick            ##
## Posizione: centro dello stand (pavimento)            ##
## Un fuoco d'artificio che esplode subito (LifeTime 0) ##
## in un punto a caso tra 6 e 9 blocchi dal centro, da  ##
## 2 a 7 blocchi più in alto. Stessi colori dei         ##
## festeggiamenti di fine round                         ##
##########################################################

# Direzione, distanza, quota e colore
summon marker ~ ~ ~ {Tags:["fireworks.point"]}
execute as @e[type=marker,tag=fireworks.point,limit=1] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result storage arenaproject:game_memory fireworks.distance int 1 run random value 6..9
execute store result storage arenaproject:game_memory fireworks.height int 1 run random value 2..7
function arenaproject:match/fireworks/color

# Spostamento ed esplosione
execute as @e[type=marker,tag=fireworks.point,limit=1] run function arenaproject:match/fireworks/burst_place with storage arenaproject:game_memory fireworks

# Pulizia
kill @e[type=marker,tag=fireworks.point]
data remove storage arenaproject:game_memory fireworks
