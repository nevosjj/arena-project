##########################################################
## Chiamata da animation/deaths/blood_burst/gib/tick    ##
## Esecutore e posizione: un pezzo a terra              ##
## ap.animation = tick da quando è atterrato.           ##
## 1 la macchia cresce, 40 il pezzo si rimpicciolisce   ##
## in 12 tick, 53 via                                   ##
##########################################################

execute if score @s ap.animation matches 1 as @e[type=block_display,tag=death.bb_pool_new,distance=..0.1] run function arenaproject:animation/deaths/blood_burst/gib/pool
execute if score @s ap.animation matches 40 on passengers run data modify entity @s interpolation_duration set value 12
execute if score @s ap.animation matches 40 on passengers run data modify entity @s transformation.scale set value [0f,0f,0f]
execute if score @s ap.animation matches 40 on passengers run data modify entity @s start_interpolation set value 0
execute if score @s ap.animation matches 53.. run function arenaproject:animation/deaths/general/remove
