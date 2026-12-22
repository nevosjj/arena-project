#########################################################
## Chiamata da animation/deaths/blood_burst/tick       ##
## Esecutore e posizione: il marker                    ##
## La testa trema: ogni tick uno scatto di pochi pixel ##
#########################################################

data modify storage arenaproject:game_memory deathHead set value {shake:[0f,1.05f,0f]}
execute store result storage arenaproject:game_memory deathHead.shake[0] float 0.01 run random value -5..5
execute store result storage arenaproject:game_memory deathHead.shake[2] float 0.01 run random value -5..5
execute as @e[type=item_display,tag=death.bb_head,distance=..0.1] run data modify entity @s interpolation_duration set value 1
execute as @e[type=item_display,tag=death.bb_head,distance=..0.1] run data modify entity @s transformation.translation set from storage arenaproject:game_memory deathHead.shake
execute as @e[type=item_display,tag=death.bb_head,distance=..0.1] run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead
playsound block.amethyst_block.chime player @a ~ ~ ~ 0.8 2
