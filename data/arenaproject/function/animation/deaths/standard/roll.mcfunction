##############################################################
## Chiamata da animation/deaths/standard/rotate             ##
## Esecutore: la testa, a terra                             ##
## Asse orizzontale, di traverso al movimento (vz, 0, -vx), ##
## angolo in base alla strada fatta (head/roll_angle)       ##
##############################################################

data modify storage arenaproject:game_memory deathHead set value {axis:[0f,0f,0f],turn:[]}
data modify storage arenaproject:game_memory deathHead.motion set from entity @s Motion
execute store result storage arenaproject:game_memory deathHead.axis[0] float 1 run data get storage arenaproject:game_memory deathHead.motion[2] 1000
execute store result storage arenaproject:game_memory deathHead.axis[2] float 1 run data get storage arenaproject:game_memory deathHead.motion[0] -1000
data modify storage arenaproject:game_memory deathHead.angle set compute default float arenaproject:animation/head/roll_angle
function arenaproject:animation/deaths/standard/turn
data remove storage arenaproject:game_memory deathHead
