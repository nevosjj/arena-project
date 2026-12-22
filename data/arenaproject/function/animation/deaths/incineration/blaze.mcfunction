###########################################################
## Chiamata da animation/deaths/incineration/burn        ##
## Esecutore: la testa conficcata                        ##
## Il fuoco nato il tick prima cresce in 6 tick (scala e ##
## spostamento insieme: resta centrato)                  ##
###########################################################

execute on passengers if entity @s[tag=death.inc_fire_new] run data modify entity @s transformation.translation set value [-0.7f,-0.7f,-0.7f]
execute on passengers if entity @s[tag=death.inc_fire_new] run data modify entity @s transformation.scale set value [1.4f,1.4f,1.4f]
execute on passengers if entity @s[tag=death.inc_fire_new] run data modify entity @s start_interpolation set value 0
execute on passengers run tag @s remove death.inc_fire_new
