##############################################################
## Chiamata da animation/deaths/balloon/tick                ##
## Esecutore e posizione: il marker                         ##
## Cade a terra in 7 tick (general/ground, al massimo 12    ##
## blocchi sotto) e si raggrinzisce: piccola e schiacciata, ##
## il filo sparisce                                         ##
##############################################################

execute at @s run tag @e[type=item_display,tag=death.bal_part,distance=..0.1] add death.bal_move
scoreboard players set @s ap.temp 0
function arenaproject:animation/deaths/general/ground
execute as @e[type=item_display,tag=death.bal_move] run data modify entity @s teleport_duration set value 7
execute at @s positioned ~ ~0.15 ~ run tp @e[type=item_display,tag=death.bal_move] ~ ~ ~
execute at @s run tp @s ~ ~0.15 ~
tag @e[type=item_display,tag=death.bal_move] remove death.bal_move

execute at @s as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s interpolation_duration set value 7
execute at @s as @e[type=item_display,tag=death.bal_skin,distance=..0.1] run data modify entity @s transformation.scale set value [0.75f,0.4f,0.75f]
execute at @s as @e[type=item_display,tag=death.bal_hat,distance=..0.1] run data modify entity @s transformation.scale set value [0.85f,0.45f,0.85f]
execute at @s as @e[type=item_display,tag=death.bal_part,tag=!death.bal_string,distance=..0.1] run data modify entity @s transformation.left_rotation set value [0f,0f,0f,1f]
execute at @s as @e[type=item_display,tag=death.bal_string,distance=..0.1] run data modify entity @s transformation.scale set value [0f,0f,0f]
execute at @s as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s start_interpolation set value 0
playsound entity.puffer_fish.blow_out player @a ~ ~ ~ 0.8 1.8
