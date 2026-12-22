#######################################################
## Chiamata da animation/deaths/blood_burst/tick     ##
## Esecutore e posizione: il marker                  ##
## I raggi nati il tick prima si allungano in 5 tick ##
#######################################################

execute as @e[type=item_display,tag=death.bb_ray_grow,distance=..0.1] run data modify entity @s transformation.scale set value [1.3f,2.6f,1.3f]
execute as @e[type=item_display,tag=death.bb_ray_grow,distance=..0.1] run data modify entity @s start_interpolation set value 0
tag @e[type=item_display,tag=death.bb_ray_grow,distance=..0.1] remove death.bb_ray_grow
