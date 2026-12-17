########################################################################
## Chiamata da arenaproject:match/end/win, dopo                       ##
## arenaproject:recording/actions/start_recording e prima del cleanup ##
## Legge: arenaproject:lobby match (mode, players),                   ##
## arenaproject:match_recorder actual_match (record di Arena)         ##
## Scrive il pacchetto di risultato per la lobby:                     ##
## nevlobby:inbox result {game, mode, players:[{pid,                  ##
## UUID, name, team, winner}], record}. Ci sono tutti i               ##
## giocatori della partita, anche gli offline. Vince tutta            ##
## la squadra match.winner (arenaproject:match/end/win),              ##
## anche chi è uscito prima della fine. Il record lo archivia         ##
## la lobby (api/match_end) e lo legge solo Arena.                    ##
## Poi toglie arenaproject:lobby match                                ##
########################################################################

execute unless data storage arenaproject:lobby match run return fail

data modify storage nevlobby:inbox result set value {game:"arenaproject", players:[]}
data modify storage nevlobby:inbox result.mode set from storage arenaproject:lobby match.mode

# Tutti i giocatori, perdenti
function arenaproject:lobby/result/players

# Vincitori: la squadra che ha vinto
execute if data storage arenaproject:lobby match.winner run function arenaproject:lobby/result/winner with storage arenaproject:lobby match

# Record della partita (round, eventi, statistiche, abilità)
data modify storage nevlobby:inbox result.record set from storage arenaproject:match_recorder actual_match

data remove storage arenaproject:lobby match
return 1
