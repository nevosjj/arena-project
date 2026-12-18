#############################################################
## Chiamata da arenaproject:skills/list/support/portal/end ##
## Macro: arenaproject:game_memory portal_end (ID)         ##
#############################################################

$execute as @e[type=marker,tag=portal.marker,scores={ap.ID=$(ID)}] at @s run function arenaproject:skills/list/support/portal/vanish with entity @s data
