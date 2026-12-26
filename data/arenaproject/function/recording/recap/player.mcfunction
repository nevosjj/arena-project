##################################################################
## Chiamata da arenaproject:recording/recap/save e da sé stessa ##
## Esecutore: un giocatore in partita                           ##
## Giocatore queue[0]: totali, uccisore, danni e cure in ordine ##
##################################################################

data modify storage arenaproject:recap out set value {name:"",total:0,count:0,healed:0,hits:[],heals:[]}
data modify storage arenaproject:recap out.name set from storage arenaproject:recap queue[0].username
data modify storage arenaproject:recap out.total set from storage arenaproject:recap queue[0].recap.total
data modify storage arenaproject:recap out.count set from storage arenaproject:recap queue[0].recap.count
data modify storage arenaproject:recap out.healed set from storage arenaproject:recap queue[0].recap.healed
data modify storage arenaproject:recap out.killer set from storage arenaproject:recap queue[0].recap.killer

# Danni
data modify storage arenaproject:recap data set value {hits:[]}
data modify storage arenaproject:recap data.total set from storage arenaproject:recap out.total
data modify storage arenaproject:recap data.hits set from storage arenaproject:recap queue[0].recap.hits
data modify storage arenaproject:recap sorted set value []
execute if data storage arenaproject:recap data.hits[0] run function arenaproject:recording/recap/sort
data modify storage arenaproject:recap out.hits set from storage arenaproject:recap sorted

# Cure
data modify storage arenaproject:recap data set value {hits:[]}
data modify storage arenaproject:recap data.total set from storage arenaproject:recap out.healed
data modify storage arenaproject:recap data.hits set from storage arenaproject:recap queue[0].recap.heals
data modify storage arenaproject:recap sorted set value []
execute if data storage arenaproject:recap data.hits[0] run function arenaproject:recording/recap/sort
data modify storage arenaproject:recap out.heals set from storage arenaproject:recap sorted

data modify storage arenaproject:match_recorder actual_match.rounds[-1].recap append from storage arenaproject:recap out
data remove storage arenaproject:recap queue[0]
execute if data storage arenaproject:recap queue[0] run function arenaproject:recording/recap/player
