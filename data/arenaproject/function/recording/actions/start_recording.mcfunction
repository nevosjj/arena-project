######################################################################
## Chiamata da arenaproject:match/end/win                           ##
## Completa arenaproject:match_recorder actual_match. Non la salva: ##
## arenaproject:lobby/result la mette nel pacchetto di              ##
## risultato e la lobby la archivia                                 ##
######################################################################

# Durata della partita (orologio della sidebar)
execute store result storage arenaproject:match_recorder actual_match.duration.m int 1.0 run scoreboard players get #match ap.match.minutes
execute store result storage arenaproject:match_recorder actual_match.duration.s int 1.0 run scoreboard players get #match ap.match.seconds

# Durata media dei round
data modify storage arenaproject:match_recorder actual_match.avg_round.m set compute default integer arenaproject:recording/round/average_minutes
data modify storage arenaproject:match_recorder actual_match.avg_round.s set compute default integer arenaproject:recording/round/average_seconds

# Giocatori (statistiche, abilità, vincitore)
execute as @a[tag=in_game] run function arenaproject:recording/transfer/player

# Rimozione dati usati solo per i calcoli
data remove storage arenaproject:match_recorder actual_match.round_count
data remove storage arenaproject:match_recorder actual_match.rounds_seconds
