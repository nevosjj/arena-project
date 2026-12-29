############################################################################
## Chiamata da arenaproject:effects/disarm/tick, quando cambia il secondo ##
## Esecutore: il giocatore disarmato (ap.temp = secondi)                  ##
## Macro: disarm_tick (ID)                                                ##
## Nome del proprietario e secondi: rossi finché non si può raccogliere,  ##
## verdi quelli che mancano al ritorno automatico                         ##
############################################################################

scoreboard players operation @s ap.disarm.shown = @s ap.temp

data modify storage arenaproject:game_memory disarm_label set value {name:"",color:"red"}
$data modify storage arenaproject:game_memory disarm_label.ID set value $(ID)
$data modify storage arenaproject:game_memory disarm_label.name set from storage arenaproject:game_memory players[{ID:$(ID)}].username
execute store result storage arenaproject:game_memory disarm_label.seconds int 1 run scoreboard players get @s ap.temp
execute unless score @s ap.disarm.lock matches 1.. run data modify storage arenaproject:game_memory disarm_label.color set value "green"
function arenaproject:effects/disarm/sword/label_set with storage arenaproject:game_memory disarm_label
data remove storage arenaproject:game_memory disarm_label
