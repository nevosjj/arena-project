#####################################################
## Chiamata da arenaproject:match/display/update   ##
## Sostituisce la vita nella sidebar con "MORTO"   ##
#####################################################

function arenaproject:match/display/dots
function arenaproject:match/display/row_dead with storage arenaproject:game_memory sidebarDots
data remove storage arenaproject:game_memory sidebarDots
