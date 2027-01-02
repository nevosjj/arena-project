##############################################################
## Chiamata da arenaproject:skills/list/utility/grapple/end ##
## Esecutore: il gancio | Macro: i suoi data (victim)       ##
##############################################################

$execute as @a[scores={ap.ID=$(victim)}] run function arenaproject:skills/list/utility/grapple/launch/stop
