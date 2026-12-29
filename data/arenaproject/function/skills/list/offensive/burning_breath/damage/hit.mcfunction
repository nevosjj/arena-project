###############################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/damage/sweep || damage/step ##
## Esecutore: il bersaglio                                                                   ##
## Togliendo target.selected ogni bersaglio viene colpito una volta                          ##
###############################################################################################

tag @s remove target.selected
function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource
