##########################################################
## Chiamata da animation/deaths/blood_burst/tick        ##
## Esecutore e posizione: il marker | Macro: y (altezza ##
## della testa sul marker), v (volume del battito)      ##
## La testa sale a y e si gira di poco, in 10 tick      ##
##########################################################

function arenaproject:animation/deaths/general/tilt {lo:-100,hi:100,min:8,max:22}
$execute as @e[type=item_display,tag=death.bb_head,distance=..0.1] run function arenaproject:animation/deaths/blood_burst/move {y:$(y),d:10}
data remove storage arenaproject:game_memory deathHead
$playsound entity.warden.heartbeat player @a ~ ~ ~ $(v) 0.8
