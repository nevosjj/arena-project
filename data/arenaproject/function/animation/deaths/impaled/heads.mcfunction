############################################################
## Chiamata da impaled/hop || erupt || pierce || slide || ##
## retract                                                ##
## Esecutore e posizione: il marker | Macro: y (altezza   ##
## della testa sul terreno), d (durata)                   ##
## Rotazione: deathHead.turn, se c'è                      ##
############################################################

$execute as @e[type=item_display,tag=death.imp_head,distance=..0.1] run data modify entity @s interpolation_duration set value $(d)
$execute as @e[type=item_display,tag=death.imp_head,distance=..0.1] run data modify entity @s transformation.translation set value [0f,$(y)f,0f]
execute if data storage arenaproject:game_memory deathHead.turn[3] as @e[type=item_display,tag=death.imp_head,distance=..0.1] run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
execute as @e[type=item_display,tag=death.imp_head,distance=..0.1] run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead
