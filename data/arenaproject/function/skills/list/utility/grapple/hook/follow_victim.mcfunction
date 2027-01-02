######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/follow ##
## Esecutore: il gancio | Macro: i suoi data (victim)               ##
######################################################################

$execute unless entity @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(victim)}] run return fail
$execute at @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] run tp @s ~ ~1 ~
return 1
