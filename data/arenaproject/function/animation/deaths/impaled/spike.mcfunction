#############################################################
## Chiamata da impaled/erupt || impaled/retract            ##
## Esecutore: un pezzo della stalagmite | Macro: t (quanto ##
## sale, in decimi di blocco; in negativo scende), d       ##
## (durata)                                                ##
#############################################################

execute store result score @s ap.temp run data get entity @s transformation.translation[1] 10
$scoreboard players add @s ap.temp $(t)
execute store result entity @s transformation.translation[1] float 0.1 run scoreboard players get @s ap.temp
$data modify entity @s interpolation_duration set value $(d)
data modify entity @s start_interpolation set value 0
scoreboard players reset @s ap.temp
