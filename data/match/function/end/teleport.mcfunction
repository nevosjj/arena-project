##########################################################
## Chiamata da root:ticks/stopwatches (match:win_break, ##
## dopo i festeggiamenti) || admin:main/cancel_match    ##
## Chiude la partita per la lobby. Mappa (close),       ##
## stato, tp, gamemode, squadra, actionbar, messaggio   ##
## e gamerule: li fa nevlobby:api/match_end             ##
##########################################################

# Rimozione stopwatch
stopwatch remove match:win_break

# Fine partita per la lobby: chiude l'arena (close), la libera e riporta i giocatori in lobby
function nevlobby:api/match_end {game:"arenaproject"}
