# Assegnazione tag finder
tag @s add golden_apple.finder

# Cerchio del raggio, ai piedi (il marker è un blocco più in alto)
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/ground_ring/show with entity @s data

# Ricerca 
function arenaproject:skills/auxiliary/targeting/search_heal \
    with entity @s data

# Cleanup
kill @s