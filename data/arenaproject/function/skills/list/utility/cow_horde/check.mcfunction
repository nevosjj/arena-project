#######################################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/move e cow_horde/setup_cow ##
## Esecutore: l'evocazione | Posizione: il punto da provare,                         ##
## alla stessa altezza della mucca                                                   ##
## Tag cow_horde.half: la mucca sta su una lastra bassa                              ##
## (piedi a metà blocco). Spazio per il corpo: 2 blocchi.                            ##
## Restituisce: 0 muro, 1 stessa altezza, 2 mezzo gradino su                         ##
#######################################################################################

## Piedi a blocco intero
# Libero
execute if entity @s[tag=!cow_horde.half] if block ~ ~ ~ #arenaproject:skills/raycast if block ~ ~1 ~ #arenaproject:skills/raycast run return 1
# Lastra bassa: mezzo gradino
execute if entity @s[tag=!cow_horde.half] if block ~ ~ ~ #minecraft:slabs[type=bottom] if block ~ ~1 ~ #arenaproject:skills/raycast run return 2

## Piedi a metà blocco (sopra una lastra)
# Libero o un'altra lastra alla stessa altezza
execute if entity @s[tag=cow_horde.half] if block ~ ~1 ~ #arenaproject:skills/raycast if block ~ ~ ~ #arenaproject:skills/raycast run return 1
execute if entity @s[tag=cow_horde.half] if block ~ ~1 ~ #arenaproject:skills/raycast if block ~ ~ ~ #minecraft:slabs[type=bottom] run return 1
# Blocco pieno: mezzo gradino (dalla lastra al blocco)
execute if entity @s[tag=cow_horde.half] if block ~ ~1 ~ #arenaproject:skills/raycast if block ~ ~2 ~ #arenaproject:skills/raycast run return 2

## Muro
return 0
