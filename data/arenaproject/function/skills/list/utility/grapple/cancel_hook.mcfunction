#################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/cancel ##
## Macro: game_memory grapple_cancel (ID)                      ##
#################################################################

$execute as @e[type=marker,tag=grapple.hook,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/snap with entity @s data
