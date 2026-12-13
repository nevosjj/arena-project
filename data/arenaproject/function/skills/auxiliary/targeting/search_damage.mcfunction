#############################################################################################
## Chiamata dalle abilità di danno (es. tornado, lightning_strike)                         ##
## Uso: function arenaproject:skills/auxiliary/targeting/search_damage with entity @s data ##
## Esecutore e posizione: il finder                                                        ##
## Danneggia TUTTI i nemici nel raggio (giocatori ed evocazioni).                          ##
#############################################################################################

# Selezione
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data

# Danno
$execute as @e[tag=target.selected,distance=..$(range)] run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource

# Chiusura
function arenaproject:skills/auxiliary/targeting/clear
