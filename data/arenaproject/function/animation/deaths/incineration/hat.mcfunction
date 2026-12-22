#######################################################
## Chiamata da animation/deaths/incineration/burn    ##
## Esecutore e posizione: la testa conficcata        ##
## La decorazione brucia: si rimpicciolisce fino a   ##
## sparire in 10 tick (incineration/skull la toglie) ##
#######################################################

execute on passengers if entity @s[tag=death.inc_hat] run data modify entity @s interpolation_duration set value 10
execute on passengers if entity @s[tag=death.inc_hat] run data modify entity @s transformation.scale set value [0f,0f,0f]
execute on passengers if entity @s[tag=death.inc_hat] run data modify entity @s start_interpolation set value 0
particle white_ash ~ ~0.6 ~ 0.25 0.3 0.25 0 30 force
particle flame ~ ~0.6 ~ 0.2 0.2 0.2 0.03 10 force
playsound entity.generic.burn player @a ~ ~ ~ 1 1.2
