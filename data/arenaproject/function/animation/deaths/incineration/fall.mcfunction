#########################################################
## Chiamata da animation/deaths/incineration/tick      ##
## Esecutore e posizione: la testa, in volo            ##
## A terra (o dopo 30 tick) si conficca. In volo la    ##
## direzione gira di 30° a ogni tick: scende a spirale ##
#########################################################

execute if score @s ap.animation matches 30.. run return run function arenaproject:animation/deaths/incineration/stick
execute if score @s ap.animation matches 3.. if entity @s[nbt={OnGround:1b}] run return run function arenaproject:animation/deaths/incineration/stick

# Spirale
execute store result score @s ap.temp run data get entity @s data.yaw
scoreboard players add @s ap.temp 30
execute store result entity @s data.yaw float 1 run scoreboard players get @s ap.temp
execute store result storage arenaproject:game_memory deathHead.yaw float 1 run scoreboard players get @s ap.temp
data modify storage arenaproject:game_memory deathHead.speed set value 0.16f
execute store result entity @s Motion[0] double 0.001 run compute default float arenaproject:animation/head/motion_x 1000
execute store result entity @s Motion[2] double 0.001 run compute default float arenaproject:animation/head/motion_z 1000
data remove storage arenaproject:game_memory deathHead

particle smoke ~ ~0.3 ~ 0.05 0.05 0.05 0.01 1 force

# Rotazione, ogni 2 tick
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:2}
execute if score @s ap.temp2 matches 0 run function arenaproject:animation/deaths/standard/spin
