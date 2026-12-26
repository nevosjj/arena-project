################################################################
## Chiamata da arenaproject:health/regeneration/heal          ##
## Esecutore: il giocatore che rigenera                       ##
## Macro: arenaproject:game_memory regen (ID, step, healed)   ##
## Dà la cura alla prima fonte in coda, poi le toglie lo step ##
################################################################

$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].regen[0] run return 0

$data modify storage arenaproject:game_memory recap_heal set from storage arenaproject:game_memory players[{ID:$(ID)}].regen[0]
data modify storage arenaproject:game_memory recap_heal.ID set from storage arenaproject:game_memory regen.ID
data modify storage arenaproject:game_memory recap_heal.damage set from storage arenaproject:game_memory regen.healed
execute unless data storage arenaproject:game_memory regen{healed:0} run function arenaproject:health/recap/heal/add with storage arenaproject:game_memory recap_heal
data remove storage arenaproject:game_memory recap_heal

$function arenaproject:health/recap/regen/use {ID:$(ID),amount:$(step)}
