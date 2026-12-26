#############################################################
## Chiamata da arenaproject:animation/deaths/general/actor ##
## Esecutore e posizione: un pezzo                         ##
## In volo: scia di sangue, gira, e a ogni urto contro     ##
## muri o terreno fa "splat" (gib/splat). A terra si       ##
## ferma, fa la macchia e si rimpicciolisce (gib/down).    ##
## Il volo lo fa il gioco: urti riconosciuti come in       ##
## standard/tick (provider animation/head/impact)          ##
#############################################################

function arenaproject:animation/deaths/general/clock
execute if entity @s[tag=death.bb_down] run return run function arenaproject:animation/deaths/blood_burst/gib/down
execute if score @s ap.animation matches 60.. run return run function arenaproject:animation/deaths/general/remove
# Caduta fuori dalla mappa
execute if dimension arenaproject:world if entity @s[y=-190,dy=200] run return run function arenaproject:animation/deaths/general/remove
execute if entity @s[y=-240,dy=200] run return run function arenaproject:animation/deaths/general/remove
execute if score @s ap.animation matches 3.. if entity @s[nbt={OnGround:1b}] run return run function arenaproject:animation/deaths/blood_burst/gib/land

# Urti (gravità esclusa, come standard/tick). Al primo tick manca la velocità di prima
execute store result score @s ap.motion.x2 run data get entity @s Motion[0] 1000
execute store result score @s ap.motion.y2 run data get entity @s Motion[1] 1000
execute store result score @s ap.motion.z2 run data get entity @s Motion[2] 1000
scoreboard players set @s ap.temp 0
execute if score @s ap.motion.x1 = @s ap.motion.x1 store result score @s ap.temp run compute entity @s integer arenaproject:animation/head/impact
scoreboard players operation @s ap.motion.x1 = @s ap.motion.x2
scoreboard players operation @s ap.motion.y1 = @s ap.motion.y2
scoreboard players operation @s ap.motion.z1 = @s ap.motion.z2
execute if score @s ap.temp matches 150.. run function arenaproject:animation/deaths/blood_burst/gib/splat

particle dust{color:[0.5,0.0,0.02],scale:1.0} ~ ~0.15 ~ 0 0 0 0 1 force

execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:2}
execute if score @s ap.temp2 matches 0 run function arenaproject:animation/deaths/standard/spin
