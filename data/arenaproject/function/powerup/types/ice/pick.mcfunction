#######################################################################
## Chiamata da arenaproject:powerup/logic/pick                       ##
## Esecutore: il giocatore                                           ##
## Macro: arenaproject:match_data mode.powerups[ice] (duration)      ##
## Per duration tick i suoi colpi di spada applicano Rallentamento e ##
## Debolezza (types/ice/hit). Se è già attiva riparte solo il timer  ##
#######################################################################

execute unless entity @s[tag=powerup.ice] run function arenaproject:powerup/types/ice/start

$scoreboard players set @s ap.powerup.ice_timer $(duration)
function arenaproject:health/auxiliary/actionbar
