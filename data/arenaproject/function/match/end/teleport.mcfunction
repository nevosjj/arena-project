##############################################################################
## Chiamata da arenaproject:tick/stopwatches (arenaproject:match/win_break, ##
## dopo i festeggiamenti) || arenaproject:match/end/cancel                  ##
## Chiude la partita per la lobby. Mappa (close),                           ##
## stato, tp, gamemode, squadra, actionbar, messaggio                       ##
## e gamerule: li fa nevlobby:api/match_end                                 ##
##############################################################################

# Rimozione stopwatch
stopwatch remove arenaproject:match/win_break

# Fine partita per la lobby: chiude l'arena (close), la libera e riporta i giocatori in lobby
function nevlobby:api/match_end {game:"arenaproject"}
