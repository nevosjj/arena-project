#########################################################################
## Chiamata da arenaproject:effects/disarm/sword/tick                  ##
## Esecutore: la spada piantata (ap.temp = tick da quando è a terra)   ##
## Vibra appena piantata, poi dondola piano. Ruota attorno alla punta: ##
## il centro si ricalcola da data.tip e dal pitch                      ##
## (provider arenaproject:effects/disarm/sway)                         ##
#########################################################################

data modify storage arenaproject:game_memory disarm_sway set from entity @s data.tip
data modify storage arenaproject:game_memory disarm_sway.yaw set from entity @s data.yaw
execute store result storage arenaproject:game_memory disarm_sway.t int 1 run scoreboard players get @s ap.temp
data modify storage arenaproject:game_memory disarm_sway.pitch set compute default float arenaproject:effects/disarm/sway
function arenaproject:effects/disarm/sword/sway_move with storage arenaproject:game_memory disarm_sway
data remove storage arenaproject:game_memory disarm_sway
