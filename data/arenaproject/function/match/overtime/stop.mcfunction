###############################################################
## Chiamata da arenaproject:match/round/pause,               ##
## arenaproject:match/round/new, arenaproject:match/end/win, ##
## arenaproject:admin/main/cancel_match,                     ##
## arenaproject:admin/main/no_overtime                       ##
## La funzione ferma le cose inerenti                        ##
## all'overtime                                              ##
###############################################################

# Rimozione stopwatch: senza, l'overtime poteva scattare durante la pausa
# tra un round e l'altro e restare attivo nel round successivo
stopwatch remove arenaproject:match/overtime

# Anello
function arenaproject:match/overtime/ring/stop

# Cielo
function arenaproject:sky/overtime/stop with storage arenaproject:sky map

# Resetta il punteggio di overtime
scoreboard players reset #overtime

# Via la riga dell'overtime dalla sidebar
scoreboard players reset .overtime ap.game_display