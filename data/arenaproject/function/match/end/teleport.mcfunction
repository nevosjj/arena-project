##############################################################################
## Chiamata da arenaproject:tick/stopwatches (arenaproject:match/stand,     ##
## dopo lo stand della vittoria) || arenaproject:match/end/cancel           ##
## Chiude la partita per la lobby. Mappa (close),                           ##
## stato, tp, gamemode, squadra, actionbar, messaggio                       ##
## e gamerule: li fa nevlobby:api/match_end                                 ##
##############################################################################

# Rimozione stopwatch
stopwatch remove arenaproject:match/win_break
stopwatch remove arenaproject:match/stand

# Fine partita per la lobby: chiude l'arena (close), la libera e riporta i giocatori in lobby
execute in minecraft:overworld run function nevlobby:api/match_end {game:"arenaproject"}
