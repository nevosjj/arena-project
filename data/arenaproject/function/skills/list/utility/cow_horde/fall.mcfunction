#################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/move ##
## Esecutore e posizione: l'evocazione, con il vuoto sotto     ##
## Scende di 0.5 blocchi a tick; se lì c'è il pavimento ci si  ##
## appoggia sopra (sopra una lastra bassa: a metà blocco)      ##
#################################################################

# Ancora vuoto
execute if block ~ ~-0.5 ~ #arenaproject:skills/raycast run return run tp @s ~ ~-0.5 ~

# Atterraggio su una lastra bassa
execute positioned ~ ~-0.5 ~ if block ~ ~ ~ #minecraft:slabs[type=bottom] align y run return run tp @s ~ ~0.5 ~

# Atterraggio sul blocco sotto
execute positioned ~ ~-0.5 ~ align y positioned ~ ~1 ~ run tp @s ~ ~ ~
