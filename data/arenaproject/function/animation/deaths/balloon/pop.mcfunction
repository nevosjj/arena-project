########################################################
## Chiamata da animation/deaths/balloon/tick          ##
## Esecutore e posizione: il marker                   ##
## Si buca: soffio, e comincia a sgonfiarsi (34 tick) ##
########################################################

playsound entity.puffer_fish.blow_out player @a ~ ~ ~ 1.5 1
playsound entity.breeze.wind_burst player @a ~ ~ ~ 0.8 1.6
particle cloud ~ ~ ~ 0.2 0.2 0.2 0.05 10 force
execute as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s interpolation_duration set value 34
execute as @e[type=item_display,tag=death.bal_skin,distance=..0.1] run data modify entity @s transformation.scale set value [1f,1f,1f]
execute as @e[type=item_display,tag=death.bal_hat,distance=..0.1] run data modify entity @s transformation.scale set value [1.14f,1.14f,1.14f]
execute as @e[type=item_display,tag=death.bal_string,distance=..0.1] run data modify entity @s transformation.translation set value [0f,-0.75f,0f]
execute as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s start_interpolation set value 0
