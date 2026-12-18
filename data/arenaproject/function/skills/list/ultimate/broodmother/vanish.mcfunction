####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore: l'evocazione | Ragno sparito o volo troppo lungo    ##
## (fuori dalla mappa): sparisce senza dividersi                  ##
####################################################################

execute as @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] run function arenaproject:summon/kill
function arenaproject:summon/kill
