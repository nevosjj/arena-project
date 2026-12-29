#############################################################################
## Chiamata da arenaproject:effects/disarm/sword/tick                      ##
## Esecutore: la spada in volo (ap.temp = tick di volo)                    ##
## Arco da p0 a p1 (provider arenaproject:effects/disarm/fly_*), un quarto ##
## di giro ogni 2 tick                                                     ##
#############################################################################

data modify storage arenaproject:game_memory disarm_fly set from entity @s data
execute store result storage arenaproject:game_memory disarm_fly.t int 1 run scoreboard players get @s ap.temp
data modify storage arenaproject:game_memory disarm_fly.x set compute default float arenaproject:effects/disarm/fly_x
data modify storage arenaproject:game_memory disarm_fly.y set compute default float arenaproject:effects/disarm/fly_y
data modify storage arenaproject:game_memory disarm_fly.z set compute default float arenaproject:effects/disarm/fly_z
function arenaproject:effects/disarm/sword/fly_move with storage arenaproject:game_memory disarm_fly
data remove storage arenaproject:game_memory disarm_fly

# Tick dispari: 1, 3, 5... 19
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.temp",target:{type:"context",target:"this"},fallback:0},right:2}
execute unless score @s ap.temp2 matches 1 run return 0
data modify entity @s transformation.left_rotation set from entity @s data.spin[0]
data modify entity @s data.spin append from entity @s data.spin[0]
data remove entity @s data.spin[0]
data merge entity @s {start_interpolation:0,interpolation_duration:2}
execute at @s run playsound entity.player.attack.sweep player @a ~ ~ ~ 0.25 2
