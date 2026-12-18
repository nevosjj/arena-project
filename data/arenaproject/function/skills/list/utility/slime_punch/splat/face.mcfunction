####################################################################
## Chiamata da slime_punch/splat/ray                              ##
## Esecutore: il marker (Rotation = direzione del volo)           ##
## Posizione: davanti al muro, a meno di 0.05 blocchi             ##
## Faccia del muro tra le quattro direzioni. Su uno spigolo preso ##
## in diagonale nessuna va bene: schizzo girato come il volo      ##
####################################################################

execute rotated 0 0 if block ^ ^ ^0.055 #minecraft:blocks_motion run return run function arenaproject:skills/list/utility/slime_punch/splat/place {yaw:0}
execute rotated 90 0 if block ^ ^ ^0.055 #minecraft:blocks_motion run return run function arenaproject:skills/list/utility/slime_punch/splat/place {yaw:90}
execute rotated 180 0 if block ^ ^ ^0.055 #minecraft:blocks_motion run return run function arenaproject:skills/list/utility/slime_punch/splat/place {yaw:180}
execute rotated -90 0 if block ^ ^ ^0.055 #minecraft:blocks_motion run return run function arenaproject:skills/list/utility/slime_punch/splat/place {yaw:-90}

execute store result storage arenaproject:game_memory slime_splat.yaw int 1 run data get entity @s Rotation[0]
function arenaproject:skills/list/utility/slime_punch/splat/place with storage arenaproject:game_memory slime_splat
data remove storage arenaproject:game_memory slime_splat
return 1
