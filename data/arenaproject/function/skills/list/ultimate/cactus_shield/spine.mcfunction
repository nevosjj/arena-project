#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/setup ##
## Posizione: il caster                                              ##
## Macro: yaw (direzione), y e z (base della spina), qx e qw         ##
## (inclinazione). Punta in fuori: si allunga cambiando solo         ##
## scale[1] (cactus_shield/stretch)                                  ##
#######################################################################

$summon block_display ~ ~ ~ {Tags:["cactus_shield.part","cactus_shield.spine","cactus_shield.new"],Rotation:[$(yaw)f,0f],teleport_duration:1,interpolation_duration:5,block_state:{id:"minecraft:pointed_dripstone"},transformation:{left_rotation:[$(qx)f,0f,0f,$(qw)f],right_rotation:[0f,0f,0f,1f],translation:[-0.225f,$(y)f,$(z)f],scale:[0.45f,0.35f,0.45f]}}
