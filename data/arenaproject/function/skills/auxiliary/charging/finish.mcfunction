######################################################################
## Chiamata da charging/tick ||                                     ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset              ##
## Esecutore e posizione: il giocatore che carica                   ##
## Macro: to ("release" = rilascio, "cancel" = carica persa)        ##
## Prima la funzione dell'abilità, che legge ancora le cariche, poi ##
## si azzera lo stato                                               ##
######################################################################

$function arenaproject:skills/auxiliary/charging/route {to:"$(to)"}
function arenaproject:skills/auxiliary/charging/clear

# Dati dell'abilità
execute store result storage arenaproject:game_memory charging.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/auxiliary/charging/forget with storage arenaproject:game_memory charging
data remove storage arenaproject:game_memory charging

function arenaproject:health/auxiliary/actionbar
