################################################################
## Chiamata da animation/deaths/standard/rotate               ##
## Esecutore: la testa                                        ##
## Orientamento nuovo = data.turn * data.spin (prodotto di    ##
## quaternioni, provider arenaproject:animation/head/spin_*). ##
## Il client lo spalma su 2 tick                              ##
################################################################

data modify storage arenaproject:game_memory deathHead set value {next:[]}
data modify storage arenaproject:game_memory deathHead.spin set from entity @s data.spin
data modify storage arenaproject:game_memory deathHead.turn set from entity @s data.turn
data modify storage arenaproject:game_memory deathHead.next append compute default float arenaproject:animation/head/spin_x
data modify storage arenaproject:game_memory deathHead.next append compute default float arenaproject:animation/head/spin_y
data modify storage arenaproject:game_memory deathHead.next append compute default float arenaproject:animation/head/spin_z
data modify storage arenaproject:game_memory deathHead.next append compute default float arenaproject:animation/head/spin_w
data modify entity @s data.spin set from storage arenaproject:game_memory deathHead.next
execute on passengers run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.next
execute on passengers run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead
