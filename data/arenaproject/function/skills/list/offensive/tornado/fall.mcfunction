#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/move ##
## Esecutore e posizione: il marker, con il vuoto sotto        ##
## Scende di 0.5 blocchi a tick; se lì c'è il pavimento ci si  ##
## appoggia sopra                                              ##
#################################################################

# Ancora vuoto
execute if block ~ ~-0.5 ~ #arenaproject:skills/raycast run return run tp @s ~ ~-0.5 ~

# Atterraggio sul blocco sotto
execute positioned ~ ~-0.5 ~ align y positioned ~ ~1 ~ run tp @s ~ ~ ~
