##########################################################################
## Chiamata da arenaproject:skills/list/support/golden_apple/init       ##
## Esecutore e posizione: il marker, un blocco sopra i piedi del caster ##
## Macro: nessuna (i suoi data vanno al cerchio e al targeting)         ##
##########################################################################

# Cerchio del raggio, ai piedi (il marker è un blocco più in alto)
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/ground_ring/show with entity @s data

# Ricerca, dai piedi come il cerchio
execute positioned ~ ~-1 ~ run function arenaproject:skills/auxiliary/targeting/search_heal \
    with entity @s data

# Cleanup
kill @s