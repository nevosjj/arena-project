###############################################################################
## Chiamata da arenaproject:match/round/new e arenaproject:match/end/cleanup ##
## Elimina tutte le evocazioni (tag "summon.part"), senza destroyed.         ##
###############################################################################

execute as @e[tag=summon.part] run function arenaproject:summon/kill
