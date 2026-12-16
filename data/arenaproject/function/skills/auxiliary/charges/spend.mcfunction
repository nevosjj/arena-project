##########################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/setup   ##
## Esecutore: il giocatore | Macro: chargeCost, maxCharges, objective   ##
## Attivazione a cariche: la prima carica l'ha già pagata l'attivazione ##
## (technical.cost), le altre si comprano in automatico con l'energia   ##
## rimasta, chargeCost l'una, fino a maxCharges in tutto.               ##
## Scrive le cariche totali (1..maxCharges) nello score objective       ##
##########################################################################

# Cariche extra = max(0, min(maxCharges - 1, energia / chargeCost)) (provider arenaproject:skills/charges/*)
$data modify storage arenaproject:game_memory charges set value {cost:$(chargeCost),max:$(maxCharges)}
execute store result storage arenaproject:game_memory charges.extra int 1 run compute entity @s integer arenaproject:skills/charges/extra

# Energia spesa per le cariche extra
execute store result storage arenaproject:game_memory charges.abilityCost int 1 run compute default integer arenaproject:skills/charges/spent
execute unless data storage arenaproject:game_memory charges{abilityCost:0} run function arenaproject:experience/remove with storage arenaproject:game_memory charges

# Cariche totali
$execute store result score @s $(objective) run compute default integer arenaproject:skills/charges/total

# Pulizia
data remove storage arenaproject:game_memory charges
