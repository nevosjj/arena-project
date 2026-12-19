#######################################################################
## Chiamata da standard/new_spin || standard/roll || standard/settle ##
## Esecutore: la testa                                               ##
## Da asse e metà angolo (deathHead axis, angle) al quaternione      ##
## data.turn (provider arenaproject:animation/head/turn_*)           ##
#######################################################################

data modify storage arenaproject:game_memory deathHead.turn append compute default float arenaproject:animation/head/turn_x
data modify storage arenaproject:game_memory deathHead.turn append compute default float arenaproject:animation/head/turn_y
data modify storage arenaproject:game_memory deathHead.turn append compute default float arenaproject:animation/head/turn_z
data modify storage arenaproject:game_memory deathHead.turn append compute default float arenaproject:animation/head/turn_w
data modify entity @s data.turn set from storage arenaproject:game_memory deathHead.turn
