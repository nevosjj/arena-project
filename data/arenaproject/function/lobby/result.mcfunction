##########################################################
## Chiamata da match:end/win, prima del cleanup         ##
## Legge: arenaproject:lobby match (mode, players)      ##
## Scrive il pacchetto di risultato per la lobby:       ##
## nevlobby:inbox result {game, mode, players:[{pid,    ##
## winner}]}. Ci sono tutti i giocatori della partita,  ##
## anche gli offline (perdenti). Vince chi ha il tag    ##
## game.winner. Poi toglie arenaproject:lobby match     ##
##########################################################

execute unless data storage arenaproject:lobby match run return fail

data modify storage nevlobby:inbox result set value {game:"arenaproject", players:[]}
data modify storage nevlobby:inbox result.mode set from storage arenaproject:lobby match.mode

# Tutti i giocatori, perdenti
function arenaproject:lobby/result/players

# Vincitori
execute as @a[tag=in_game,tag=game.winner] run function arenaproject:lobby/result/winner

data remove storage arenaproject:lobby match
return 1
