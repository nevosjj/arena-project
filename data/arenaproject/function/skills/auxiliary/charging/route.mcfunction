#####################################################################
## Chiamata da charging/start || tick || finish                    ##
## Esecutore e posizione: il giocatore che carica                  ##
## Macro: to (funzione di charging/ da chiamare: sound, next,      ##
## release, cancel)                                                ##
## La chiama con i dati dell'abilità in carica di questo giocatore ##
#####################################################################

execute store result storage arenaproject:game_memory charging.ID int 1 run scoreboard players get @s ap.ID
$data modify storage arenaproject:game_memory charging.to set value "$(to)"
function arenaproject:skills/auxiliary/charging/call with storage arenaproject:game_memory charging
data remove storage arenaproject:game_memory charging
