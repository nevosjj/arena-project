###########################################################################
## Chiamata da arenaproject:powerup/logic/tick                           ##
## Esecutore: il giocatore | Posizione: il potenziamento                 ##
## Macro: i data del marker del potenziamento (type)                     ##
## Legge i parametri del tipo da arenaproject:match_data mode e li passa ##
## alla funzione pick del tipo via with storage.                         ##
## Annuncia la raccolta, applica l'effetto del tipo, poi                 ##
## rimuove il potenziamento. In overtime il ciclo non                    ##
## riparte.                                                              ##
###########################################################################

# Annuncio ed effetto del tipo
$data modify storage arenaproject:game_memory temporary.powerup_config set from storage arenaproject:match_data mode.powerups[{name:"$(type)"}]
function arenaproject:powerup/logic/pick_feedback with storage arenaproject:game_memory temporary.powerup_config
$function arenaproject:powerup/types/$(type)/pick with storage arenaproject:game_memory temporary.powerup_config
data remove storage arenaproject:game_memory temporary.powerup_config

# Statistica post-partita
scoreboard players add @s ap.poststat.powerup_picked 1

# Registrazione: raccolta (timestamps)
$function arenaproject:recording/timestamps/powerup_pick {type:"$(type)"}

# Rimozione
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=marker,tag=powerup.active]

# Ciclo: riparte l'attesa (non in overtime, né con le pozioni tolte da un admin:
# admin/main/powerup_now ne evoca una lo stesso)
stopwatch remove arenaproject:powerup/life
execute unless score #overtime ap.bool matches 1 unless data storage arenaproject:game_memory adminOff{powerups:1b} run stopwatch create arenaproject:powerup/cycle

# Sidebar
function arenaproject:powerup/display/none
