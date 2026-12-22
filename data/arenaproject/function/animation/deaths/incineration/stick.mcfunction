##########################################################
## Chiamata da animation/deaths/incineration/fall       ##
## Esecutore e posizione: la testa, appena a terra      ##
## Non rimbalza e non rotola: si conficca, mezza dentro ##
## il terreno e storta. Luce piena: dentro il blocco    ##
## resterebbe al buio. data.t riparte da 0              ##
##########################################################

tag @s add death.inc_landed
data modify entity @s NoGravity set value 1b
data modify entity @s Motion set value [0d,0d,0d]
data modify entity @s data.t set value 0

function arenaproject:animation/deaths/general/tilt {lo:-20,hi:20,min:17,max:30}
execute on passengers run data modify entity @s interpolation_duration set value 3
execute on passengers run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
execute on passengers run data modify entity @s transformation.translation set value [0f,-0.5f,0f]
execute on passengers run data modify entity @s brightness set value {sky:15,block:15}
execute on passengers run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead

playsound item.trident.hit_ground player @a ~ ~ ~ 1.5 0.6
playsound block.mud.place player @a ~ ~ ~ 1.5 0.7
particle dust_plume ~ ~0.1 ~ 0.2 0.05 0.2 0.02 12 force
