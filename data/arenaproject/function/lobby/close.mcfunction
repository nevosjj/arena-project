######################################################################
## Chiamata da nevlobby:api/call_close (API close, a                ##
## fine partita), arenaproject:lobby/abort                          ##
## Chiude l'arena: toglie la mappa, i dati di setup e               ##
## arenaproject:lobby match (partita annullata).                    ##
## Spegne il tick di Arena (arenaproject:lobby active)              ##
## e toglie le entità che solo il tick farebbe sparire.             ##
## Si può chiamare più volte (arenaproject:match/end/cleanup toglie ##
## già gli stessi storage a fine partita)                           ##
######################################################################

# Entità che spariscono da sole solo con il tick: testi di danni e cure, biscotti in volo, manichini della morte
kill @e[type=text_display,tag=feedback_text]
kill @e[type=item,tag=cookie.projectile]
kill @e[type=mannequin,tag=death_mannequin]

# Anello dell'overtime
function arenaproject:match/overtime/ring/stop

# Mappa
fill 89 -30 -1 141 16 50 air

# Dati di setup
data remove storage arenaproject:match_recorder actual_match
data remove storage arenaproject:map_data/1v1 temporary
data remove storage arenaproject:map_data/1v1 list
data remove storage arenaproject:match_data/1v1 list
data remove storage arenaproject:ability_data/offensive skills
data remove storage arenaproject:ability_data/support skills
data remove storage arenaproject:ability_data/utility skills
data remove storage arenaproject:ability_data/ultimate skills

# Dati della partita per il risultato (restano se la partita è annullata)
data remove storage arenaproject:lobby match

# Arena libera: arenaproject:tick/main si ferma
data remove storage arenaproject:lobby active
