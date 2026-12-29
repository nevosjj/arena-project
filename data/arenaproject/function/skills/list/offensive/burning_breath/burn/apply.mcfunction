######################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/damage_consequence ##
## Esecutore: il giocatore nelle fiamme                                             ##
## Macro: healCut (percentuale), burnDuration (tick)                                ##
## Ustione, esclusiva di Respiro ustionante: riduce le cure ricevute, non fa danno. ##
## Riapplicata, sostituisce quella che c'è.                                         ##
## La leggono arenaproject:health/math/incoming_heal (cure istantanee)              ##
## e il provider arenaproject:health/regen/healed (rigenerazione)                   ##
######################################################################################

execute if entity @s[tag=round.dead] run return 0

# Disarmo: colpo parato, niente effetto
execute if entity @s[tag=disarm.parried] run return 0

# Favore Stellare: una stella annulla l'effetto
execute if entity @s[tag=stellar_favor.active] run return run function arenaproject:skills/list/support/stellar_favor/absorb

$scoreboard players set @s ap.burning_breath.time $(burnDuration)
$scoreboard players set @s ap.burning_breath.cut $(healCut)
function arenaproject:health/auxiliary/actionbar
