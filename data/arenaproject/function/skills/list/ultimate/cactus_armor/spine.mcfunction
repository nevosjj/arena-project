#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/volley ##
## Posizione: il caster                                              ##
## Macro: yaw (direzione), y e z (base della spina), qx e qw         ##
## (inclinazione), length (lunghezza). Punta in fuori                ##
#######################################################################

$summon block_display ~ ~ ~ {Tags:["cactus_armor.part","cactus_armor.flying","cactus_armor.new"],Rotation:[$(yaw)f,0f],interpolation_duration:5,block_state:{id:"minecraft:pointed_dripstone"},transformation:{left_rotation:[$(qx)f,0f,0f,$(qw)f],right_rotation:[0f,0f,0f,1f],translation:[-0.225f,$(y)f,$(z)f],scale:[0.45f,$(length)f,0.45f]}}
