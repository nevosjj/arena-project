############################################################
## Chiamata da arenaproject:lobby/result, poi da sé       ##
## stessa                                                 ##
## Legge: arenaproject:lobby match.players                ##
## Per ogni giocatore aggiunge {pid, UUID, name, team,    ##
## winner:0b, picks} al risultato, consumando la lista    ##
## uno alla volta. picks = le 4 abilità (result/picks)    ##
############################################################

execute unless data storage arenaproject:lobby match.players[0] run return 0

data modify storage arenaproject:lobby temp.player set value {winner:0b}
data modify storage arenaproject:lobby temp.player.pid set from storage arenaproject:lobby match.players[0].pid
data modify storage arenaproject:lobby temp.player.UUID set from storage arenaproject:lobby match.players[0].UUID
data modify storage arenaproject:lobby temp.player.name set from storage arenaproject:lobby match.players[0].name
data modify storage arenaproject:lobby temp.player.team set from storage arenaproject:lobby match.players[0].team
function arenaproject:lobby/result/picks with storage arenaproject:lobby temp.player
data modify storage nevlobby:inbox result.players append from storage arenaproject:lobby temp.player
data remove storage arenaproject:lobby temp
data remove storage arenaproject:lobby match.players[0]

function arenaproject:lobby/result/players
