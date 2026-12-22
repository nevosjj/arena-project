############################################################
## Chiamata da animation/deaths/balloon/tick, ogni 4 tick ##
## Esecutore e posizione: il marker                       ##
## Sale di 0.3 blocchi e ondeggia di lato (direzione a    ##
## caso). Con un soffitto sopra resta dov'è               ##
############################################################

function arenaproject:animation/deaths/balloon/wobble {min:5,max:14,d:4}
execute store result entity @s Rotation[0] float 1 run random value 0..359
data modify entity @s Rotation[1] set value 0f
execute rotated as @s positioned ^ ^0.3 ^0.12 if block ~ ~0.7 ~ #arenaproject:skills/raycast run function arenaproject:animation/deaths/balloon/move {d:4}
