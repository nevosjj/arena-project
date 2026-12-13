####################################################################################################
## Chiamata dai proiettili a bersaglio singolo (es. cookie_blaster)                               ##
## Uso: function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data ##
## Esecutore e posizione: il finder                                                               ##
## Danneggia SOLO il nemico più vicino nel raggio.                                                ##
####################################################################################################

# Selezione
function arenaproject:skills/auxiliary/targeting/select_enemies_single with entity @s data

# Danno
$execute as @e[tag=target.selected,distance=..$(range)] run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource

# Chiusura
function arenaproject:skills/auxiliary/targeting/clear
