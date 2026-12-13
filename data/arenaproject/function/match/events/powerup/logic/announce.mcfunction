###############################################################
## Chiamata da arenaproject:match/events/powerup/logic/cycle ##
## Esecutore: il controller                                  ##
## Sceglie a caso il tipo (tra quelli con enabled:true) e    ##
## il punto della mappa, evoca l'anteprima e la annuncia.    ##
## Senza tipi attivi o senza punti il ciclo va a vuoto.      ##
###############################################################

# Fine dell'attesa
stopwatch remove arenaproject:match/powerup/cycle

# Lista dei potenziamenti attivi
data remove storage arenaproject:game_memory temporary.powerup
data modify storage arenaproject:game_memory temporary.powerup.pool append from storage arenaproject:match_data/1v1 list.1v1.powerups[{enabled:true}]

# Niente da evocare: si riprova dopo un'altra attesa
execute unless data storage arenaproject:game_memory temporary.powerup.pool[0] run return run stopwatch create arenaproject:match/powerup/cycle
execute unless data storage arenaproject:map_data/1v1 temporary.powerup_spawns[0] run return run stopwatch create arenaproject:match/powerup/cycle

# Dimensioni delle liste
execute store result storage arenaproject:game_memory temporary.powerup.poolSize int 1 run data get storage arenaproject:game_memory temporary.powerup.pool
execute store result storage arenaproject:game_memory temporary.powerup.spawnSize int 1 run data get storage arenaproject:map_data/1v1 temporary.powerup_spawns

# Scelta casuale (indici negativi, da -1 a -dimensione)
data modify storage arenaproject:game_memory temporary.powerup.typeIndex set value 1
data modify storage arenaproject:game_memory temporary.powerup.spawnIndex set value 1
function arenaproject:match/events/powerup/logic/choose with storage arenaproject:game_memory temporary.powerup
function arenaproject:match/events/powerup/logic/select with storage arenaproject:game_memory temporary.powerup

# Anteprima sul punto scelto
function arenaproject:match/events/powerup/logic/incoming with storage arenaproject:game_memory temporary.powerup
stopwatch create arenaproject:match/powerup/incoming

# Feedback (chat, titolo, suono, sidebar)
function arenaproject:match/events/powerup/logic/announce_feedback with storage arenaproject:game_memory temporary.powerup
data remove storage arenaproject:game_memory temporary.powerup
