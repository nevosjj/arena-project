#########################################################################
## Chiamata da arenaproject:skills/auxiliary/destination_preview/check ##
## Esecutore e posizione: il giocatore | Macro: type                   ##
## Trova quale abilità di quel tipo ha il giocatore                    ##
#########################################################################

$data modify storage arenaproject:game_memory destination_preview set value {type:"$(type)"}
execute store result storage arenaproject:game_memory destination_preview.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/auxiliary/destination_preview/find with storage arenaproject:game_memory destination_preview
function arenaproject:skills/auxiliary/destination_preview/call with storage arenaproject:game_memory destination_preview
data remove storage arenaproject:game_memory destination_preview
