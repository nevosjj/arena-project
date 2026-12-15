##########################################################
## Chiamata da arenaproject:match/intro/tick            ##
## Macro: beat (colpo appena suonato), pitch (sale a    ##
## ogni colpo)                                          ##
## Un colpo del conto alla rovescia prima della         ##
## partita, a chi è sullo stand                         ##
##########################################################

$data modify storage arenaproject:stand intro.beat set value $(beat)

$execute as @a[tag=in_game] at @s run playsound block.note_block.hat voice @s ~ ~ ~ 1 $(pitch)
$execute as @a[tag=ap.spectator,gamemode=spectator] at @s run playsound block.note_block.hat voice @s ~ ~ ~ 1 $(pitch)
