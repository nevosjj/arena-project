######################################################################################
## Chiamata da arenaproject:match/events/new_round e arenaproject:match/end/cleanup ##
## Elimina tutte le evocazioni (tag "summon.part"), senza destroyed.                ##
######################################################################################

execute as @e[tag=summon.part] run function arenaproject:skills/auxiliary/summon/kill
