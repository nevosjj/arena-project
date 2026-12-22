############################################################
## Chiamata da animation/deaths/balloon/tick, ogni 3 tick ##
## Esecutore e posizione: il marker                       ##
## Scatto di 0.9 blocchi in una direzione a caso (anche   ##
## in su o in giù). Contro un muro prova al contrario     ##
############################################################

particle cloud ~ ~ ~ 0.05 0.05 0.05 0.02 3 force
function arenaproject:animation/deaths/balloon/wobble {min:30,max:60,d:3}
execute store result entity @s Rotation[0] float 1 run random value 0..359
execute store result entity @s Rotation[1] float 1 run random value -35..35
execute rotated as @s positioned ^ ^ ^0.9 if block ~ ~ ~ #arenaproject:skills/raycast run return run function arenaproject:animation/deaths/balloon/move {d:3}
execute rotated as @s positioned ^ ^ ^-0.9 if block ~ ~ ~ #arenaproject:skills/raycast run return run function arenaproject:animation/deaths/balloon/move {d:3}
