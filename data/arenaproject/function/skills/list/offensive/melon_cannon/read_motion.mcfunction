##############################################################
## Chiamata da melon_cannon/setup || melon_cannon/turned || ##
## melon_cannon/slice/launch                                ##
## Esecutore: il melone o una fetta                         ##
## Velocità da Motion (scritto da set_motion) agli score,   ##
## in millesimi di blocco a tick. Motion da solo non muove  ##
## un display                                               ##
##############################################################

execute store result score @s ap.motion.x1 run data get entity @s Motion[0] 1000
execute store result score @s ap.motion.y1 run data get entity @s Motion[1] 1000
execute store result score @s ap.motion.z1 run data get entity @s Motion[2] 1000
