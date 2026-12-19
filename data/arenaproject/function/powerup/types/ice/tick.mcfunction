#############################################
## Chiamata da arenaproject:tick/main      ##
## Esecutore: il giocatore con il Ghiaccio ##
#############################################

scoreboard players remove @s ap.powerup.ice_timer 1
execute if score @s ap.powerup.ice_timer matches 1.. run return 0

function arenaproject:powerup/types/ice/end
function arenaproject:health/auxiliary/actionbar
