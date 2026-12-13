##########################################################################
## Chiamata da arenaproject:match/events/powerup/logic/tick             ##
## Esecutore: il giocatore | Posizione: il potenziamento                ##
## Macro: i data del marker del potenziamento (type)                    ##
## Legge i parametri del tipo da arenaproject:match_data/1v1 e li passa ##
## alla funzione pick del tipo via with storage.                        ##
## Annuncia la raccolta, applica l'effetto del tipo, poi                ##
## rimuove il potenziamento. In overtime il ciclo non                   ##
## riparte.                                                             ##
##########################################################################

# Annuncio ed effetto del tipo
$data modify storage arenaproject:game_memory temporary.powerup_config set from storage arenaproject:match_data/1v1 list.1v1.powerups[{name:"$(type)"}]
function arenaproject:match/events/powerup/logic/pick_feedback with storage arenaproject:game_memory temporary.powerup_config
$function arenaproject:match/events/powerup/types/$(type)/pick with storage arenaproject:game_memory temporary.powerup_config
data remove storage arenaproject:game_memory temporary.powerup_config

# Statistica post-partita
scoreboard players add @s ap.poststat.powerup_picked 1

# Registrazione: raccolta (timestamps)
$function arenaproject:recording/timestamps/powerup_pick {type:"$(type)"}

# Rimozione
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=marker,tag=powerup.active]

# Ciclo: riparte l'attesa (non in overtime)
stopwatch remove arenaproject:match/powerup/life
execute unless score #overtime ap.bool matches 1 run stopwatch create arenaproject:match/powerup/cycle

# Sidebar
function arenaproject:match/display/powerup/none
