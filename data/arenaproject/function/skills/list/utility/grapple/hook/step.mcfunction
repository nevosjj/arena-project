##########################################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/fly, fino a 4 volte a tick ##
## Esecutore e posizione: il gancio | Macro: x, y, z (il passo)                         ##
## Avanza, o si pianta se davanti c'è un blocco                                         ##
##########################################################################################

$execute positioned ~$(x) ~$(y) ~$(z) if block ~ ~ ~ #arenaproject:skills/raycast run return run tp @s ~ ~ ~
function arenaproject:skills/list/utility/grapple/hook/attach with storage arenaproject:game_memory grapple_step
