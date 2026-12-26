##############################################################################
## Chiamata da arenaproject:match/round/pause || arenaproject:match/end/win ##
## Fine del round: salva la sua durata e la somma al                        ##
## totale per la media (actions/start_recording)                            ##
## Scrive il vincitore e l'evento round_end (timestamps),                   ##
## poi danni e cure di tutti (arenaproject:recording/recap/save)            ##
##############################################################################

# Durata
execute store result storage arenaproject:match_recorder actual_match.rounds[-1].duration.m int 1.0 run scoreboard players get #match ap.round.minutes
execute store result storage arenaproject:match_recorder actual_match.rounds[-1].duration.s int 1.0 run scoreboard players get #match ap.round.seconds

# Totale in secondi di tutti i round
data modify storage arenaproject:match_recorder actual_match.rounds_seconds set compute default integer arenaproject:recording/round/total_seconds

# Vincitore e fine del round (timestamps)
# round.winner: tutta la squadra vincente (arenaproject:match/round/team_check o forfeit)
data modify storage arenaproject:match_recorder event set value {event:"round_end"}
execute as @a[tag=in_game,tag=round.winner] run function arenaproject:recording/timestamps/winner
function arenaproject:recording/timestamps/add
data remove storage arenaproject:match_recorder name

# Danni e cure di tutti (dopo un nuovo round non ce ne sono più: si tengono quelli già salvati)
execute if data storage arenaproject:game_memory players[].recap as @a[tag=in_game,limit=1] run function arenaproject:recording/recap/save
