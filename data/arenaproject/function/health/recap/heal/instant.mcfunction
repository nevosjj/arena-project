###################################################################
## Chiamata da arenaproject:health/math/incoming_heal (cura > 0) ##
## Esecutore: chi riceve la cura                                 ##
## Macro: who (giocatore), what (fonte)                          ##
## Cura istantanea nel riepilogo del round                       ##
###################################################################

$data modify storage arenaproject:game_memory recap_heal set value {who:"$(who)",what:"$(what)"}
execute store result storage arenaproject:game_memory recap_heal.ID int 1 run scoreboard players get @s ap.ID
execute store result storage arenaproject:game_memory recap_heal.damage int 1 run scoreboard players get @s ap.incoming_heal
function arenaproject:health/recap/heal/add with storage arenaproject:game_memory recap_heal
data remove storage arenaproject:game_memory recap_heal
