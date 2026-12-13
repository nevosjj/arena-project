######################################################################
## Chiamata da arenaproject:match/events/round_pause,               ##
## arenaproject:match/events/new_round, arenaproject:match/end/win, ##
## arenaproject:admin/main/cancel_match                             ##
## La funzione ferma le cose inerenti                               ##
## all'overtime                                                     ##
######################################################################

# Rimozione stopwatch: senza, l'overtime poteva scattare durante la pausa
# tra un round e l'altro e restare attivo nel round successivo
stopwatch remove arenaproject:match/overtime

# Resetta il punteggio di overtime
scoreboard players reset #overtime

# Aggiunta del testo di overtime
scoreboard players display name .overtime ap.game_display ""