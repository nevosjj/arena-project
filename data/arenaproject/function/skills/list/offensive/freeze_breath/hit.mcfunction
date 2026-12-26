#######################################################################
## Chiamata da arenaproject:skills/list/offensive/freeze_breath/step ##
## || setup (da vicinissimo)                                         ##
## Esecutore: il bersaglio                                           ##
## Togliendo target.selected ogni bersaglio viene colpito una volta. ##
#######################################################################

tag @s remove target.selected
function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource
