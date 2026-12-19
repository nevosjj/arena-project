#############################################################
## Chiamata da arenaproject:powerup/logic/tick             ##
## Macro: altezza di ogni pezzo (body, liquid, neck, cork) ##
## Sposta la pozione con interpolazione                    ##
#############################################################

$data modify entity @e[type=block_display,tag=powerup.body,limit=1] transformation.translation[1] set value $(body)f
$data modify entity @e[type=block_display,tag=powerup.liquid,limit=1] transformation.translation[1] set value $(liquid)f
$data modify entity @e[type=block_display,tag=powerup.neck,limit=1] transformation.translation[1] set value $(neck)f
$data modify entity @e[type=block_display,tag=powerup.cork,limit=1] transformation.translation[1] set value $(cork)f
execute as @e[type=block_display,tag=powerup.visual] run data modify entity @s start_interpolation set value 0
