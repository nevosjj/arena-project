#########################################################
## Chiamata da animation/deaths/blood_burst/rays       ##
## Esecutore e posizione: il marker                    ##
## Un raggio: centrato sulla testa (translation 1.05), ##
## rotazione a caso su qualsiasi asse                  ##
#########################################################

summon item_display ~ ~ ~ {Tags:["death.part","death.bb_ray","death.bb_ray_new"],item:{id:"minecraft:end_rod",count:1},brightness:{sky:15,block:15},interpolation_duration:5,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.05f,0f],scale:[0.6f,0.01f,0.6f]}}
function arenaproject:animation/deaths/general/tilt {lo:-100,hi:100,min:0,max:157}
data modify entity @n[type=item_display,tag=death.bb_ray_new,distance=..0.1] transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
data remove storage arenaproject:game_memory deathHead
tag @e[type=item_display,tag=death.bb_ray_new,distance=..0.1] add death.bb_ray_grow
tag @e[type=item_display,tag=death.bb_ray_new,distance=..0.1] remove death.bb_ray_new
