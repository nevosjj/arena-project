#####################################################
## Chiamata da arenaproject:match/overtime/stop || ##
## arenaproject:lobby/close                        ##
## Toglie le pareti e lo stato dell'anello         ##
#####################################################

kill @e[type=text_display,tag=overtime.ring]
data remove storage arenaproject:game_memory ring
