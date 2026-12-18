#####################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/visual ##
## Esecutore e posizione: il giocatore con il pugno carico         ##
## Macro: turn (gradi), phase (tick di anticipo nel salto)         ##
## Altezza: provider arenaproject:skills/slime_punch/hop           ##
#####################################################################

$data modify storage arenaproject:game_memory slime_view set value {turn:$(turn),phase:$(phase)}
execute store result storage arenaproject:game_memory slime_view.angle int 12 run scoreboard players get @s ap.duration.utility
execute store result storage arenaproject:game_memory slime_view.y float 0.001 run compute entity @s integer arenaproject:skills/slime_punch/hop
function arenaproject:skills/list/utility/slime_punch/visual_point with storage arenaproject:game_memory slime_view
data remove storage arenaproject:game_memory slime_view
