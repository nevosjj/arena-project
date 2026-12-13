##################################################################################################
## Chiamata dalle cure a bersaglio singolo                                                      ##
## Uso: function arenaproject:skills/auxiliary/targeting/search_heal_single with entity @s data ##
## Esecutore e posizione: il finder                                                             ##
## Cura SOLO l'alleato più vicino nel raggio (caster incluso).                                  ##
##################################################################################################

# Selezione
function arenaproject:skills/auxiliary/targeting/select_allies_single with entity @s data

# Cura
execute as @a[tag=target.selected] run function arenaproject:skills/auxiliary/targeting/apply_heal with storage arenaproject:game_memory targetSource

# Chiusura
function arenaproject:skills/auxiliary/targeting/clear
