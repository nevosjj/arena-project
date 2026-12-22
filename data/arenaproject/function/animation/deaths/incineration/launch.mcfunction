##########################################################
## Chiamata da animation/deaths/incineration/start      ##
## Esecutore e posizione: la testa appena nata          ##
## Saltino leggero lontano dall'uccisore (general/yaw), ##
## la direzione la gira poi incineration/fall           ##
##########################################################

tag @s remove death.inc_new
function arenaproject:animation/deaths/general/yaw
execute store result entity @s data.yaw float 1 run data get storage arenaproject:game_memory deathHead.yaw
data modify storage arenaproject:game_memory deathHead.speed set value 0.16f
execute store result entity @s Motion[0] double 0.001 run compute default float arenaproject:animation/head/motion_x 1000
execute store result entity @s Motion[2] double 0.001 run compute default float arenaproject:animation/head/motion_z 1000
data modify entity @s Motion[1] set value 0.2d
data remove storage arenaproject:game_memory deathHead

# Rotazione lenta
scoreboard players set @s ap.temp 450
function arenaproject:animation/deaths/standard/new_spin
