########################################################################
## Chiamata da arenaproject:match/end/win, dopo                       ##
## arenaproject:recording/actions/start_recording e prima del cleanup ##
## Legge: arenaproject:lobby match (mode, players),                   ##
## arenaproject:match_recorder actual_match (record di Arena)         ##
## Scrive il pacchetto di risultato per la lobby:                     ##
## nevlobby:inbox result {game, mode, players:[{pid,                  ##
## UUID, name, winner}], record}. Ci sono tutti i                     ##
## giocatori della partita, anche gli offline (perdenti).             ##
## Vince chi ha il tag game.winner. Il record lo archivia             ##
## la lobby (api/match_end) e lo legge solo Arena.                    ##
## Poi toglie arenaproject:lobby match                                ##
########################################################################

execute unless data storage arenaproject:lobby match run return fail

data modify storage nevlobby:inbox result set value {game:"arenaproject", players:[]}
data modify storage nevlobby:inbox result.mode set from storage arenaproject:lobby match.mode

# Tutti i giocatori, perdenti
function arenaproject:lobby/result/players

# Vincitori
execute as @a[tag=in_game,tag=game.winner] run function arenaproject:lobby/result/winner

# Record della partita (round, eventi, statistiche, abilità)
data modify storage nevlobby:inbox result.record set from storage arenaproject:match_recorder actual_match

data remove storage arenaproject:lobby match
return 1
