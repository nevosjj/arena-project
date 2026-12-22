############################################################
## Chiamata da animation/deaths/blood_burst/gib/down      ##
## Esecutore: la macchia appena nata                      ##
## Cresce in 6 tick fino a un lato a caso da 0.35 a 0.75, ##
## centrata (translation = metà lato, in negativo). Resta ##
## fino alla pulizia del round (general/clean)            ##
############################################################

tag @s remove death.bb_pool_new
execute store result score @s ap.temp run random value 35..75
execute store result entity @s transformation.scale[0] float 0.01 run scoreboard players get @s ap.temp
execute store result entity @s transformation.scale[2] float 0.01 run scoreboard players get @s ap.temp
execute store result entity @s transformation.translation[0] float -0.005 run scoreboard players get @s ap.temp
execute store result entity @s transformation.translation[2] float -0.005 run scoreboard players get @s ap.temp
data modify entity @s transformation.scale[1] set value 0.01f
data modify entity @s start_interpolation set value 0
scoreboard players reset @s ap.temp
