##########################################################
## Chiamata da recording:dialog/route                   ##
## Esecutore: il giocatore                              ##
## Copia la partita dello slot @s recording.match       ##
## in nevlobby:recording_view match                     ##
## (manca se lo slot è vuoto)                           ##
##########################################################

data remove storage nevlobby:recording_view match
execute unless score @s recording.match matches 0..6 run return fail
execute store result storage nevlobby:recording_view args.i int 1.0 run scoreboard players get @s recording.match
function recording:dialog/load_slot with storage nevlobby:recording_view args
