###########################################################
## Chiamata da slime_punch/splat/aim e da sé stessa      ##
## Esecutore: il marker | Posizione: la punta del raggio ##
## Restituisce 1 se ha trovato il muro                   ##
###########################################################

execute if block ^ ^ ^0.05 #minecraft:blocks_motion run return run function arenaproject:skills/list/utility/slime_punch/splat/face
scoreboard players remove @s ap.temp2 1
execute if score @s ap.temp2 matches ..0 run return 0
execute positioned ^ ^ ^0.05 run return run function arenaproject:skills/list/utility/slime_punch/splat/ray
