#########################################################
## Chiamata da animation/deaths/blood_burst/gib/tick   ##
## Esecutore e posizione: un pezzo, appena a terra     ##
## Si ferma, "splat" e macchia di sangue sotto (block_ ##
## display piatto, girato a caso; cresce in gib/down). ##
## data.t riparte da 0                                 ##
#########################################################

tag @s add death.bb_down
data modify entity @s NoGravity set value 1b
data modify entity @s Motion set value [0d,0d,0d]
data modify entity @s data.t set value 0
function arenaproject:animation/deaths/blood_burst/gib/splat

summon block_display ~ ~0.01 ~ {Tags:["death.part","death.bb_pool","death.bb_pool_new"],block_state:{id:"minecraft:nether_wart_block"},interpolation_duration:6,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.01f,0.01f,0.01f]}}
execute as @e[type=block_display,tag=death.bb_pool_new,distance=..0.1] store result entity @s Rotation[0] float 1 run random value 0..359
