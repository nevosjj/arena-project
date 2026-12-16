###########################################################
## Chiamata da arenaproject:match/display/setup          ##
## || arenaproject:match/round/new                       ##
## Sidebar: numero del round (#round ap.counter),        ##
## passato come macro (arenaproject:match/display/       ##
## round_write): un testo score nel nome della riga non  ##
## si aggiorna                                           ##
###########################################################

execute store result storage arenaproject:game_memory sidebarRound.n int 1 run scoreboard players get #round ap.counter
function arenaproject:match/display/round_write with storage arenaproject:game_memory sidebarRound
data remove storage arenaproject:game_memory sidebarRound
