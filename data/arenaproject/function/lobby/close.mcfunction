##########################################################
## Chiamata da nevlobby:api/call_close (API close, a    ##
## fine partita), arenaproject:lobby/abort              ##
## Chiude l'arena: toglie la mappa e i dati di setup.   ##
## Si può chiamare più volte (match:end/cleanup toglie  ##
## già gli stessi storage a fine partita)               ##
##########################################################

# Mappa
fill 89 -30 -1 141 16 50 air

# Dati di setup
data remove storage match_recorder:data actual_match
data remove storage map_data:1v1 temporary
data remove storage map_data:1v1 list
data remove storage match_data:1v1 list
data remove storage ability_data:offensive skills
data remove storage ability_data:support skills
data remove storage ability_data:utility skills
data remove storage ability_data:ultimate skills
