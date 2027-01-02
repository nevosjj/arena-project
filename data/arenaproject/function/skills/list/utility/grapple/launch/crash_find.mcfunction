#######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/launch/crash ##
## Esecutore: un gancio | Macro: i suoi data (ID)                    ##
#######################################################################

$execute if entity @a[tag=grapple.crashed,scores={ap.ID=$(ID)}] run return run tag @s add grapple.crash_hook
execute if entity @s[tag=grapple.hooked] run function arenaproject:skills/list/utility/grapple/launch/crash_victim with entity @s data
