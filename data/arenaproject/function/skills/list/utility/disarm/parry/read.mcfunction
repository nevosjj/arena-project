##########################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/parry/strike     ##
## Macro: arenaproject:game_memory disarm_parry (ID, by)                ##
## Aggiunge i numeri dell'abilità (lock, away, spread) e passa a chi ha ##
## causato il danno                                                     ##
##########################################################################

function arenaproject:skills/list/utility/disarm/guard/clash with storage arenaproject:game_memory disarm_parry
$data modify storage arenaproject:game_memory disarm_parry merge from storage arenaproject:game_memory players[{ID:$(by)}].disarm
function arenaproject:skills/list/utility/disarm/parry/disarm with storage arenaproject:game_memory disarm_parry
