####################################################
## Chiamata da animation/deaths/standard/rotate   ##
## Esecutore: la testa, quasi ferma a terra       ##
## Si raddrizza e resta lì, girata a caso, finché ##
## qualcosa non la fa rimbalzare o non scoppia    ##
####################################################

tag @s add death.head_still
data modify storage arenaproject:game_memory deathHead set value {axis:[0f,1f,0f],turn:[]}
execute store result storage arenaproject:game_memory deathHead.angle float 0.01 run random value 0..314
function arenaproject:animation/deaths/standard/turn
data modify entity @s data.spin set from entity @s data.turn
execute on passengers run data modify entity @s interpolation_duration set value 5
execute on passengers run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
execute on passengers run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead
