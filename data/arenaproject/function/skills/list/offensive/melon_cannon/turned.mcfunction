######################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/tick ##
## Esecutore: il melone appena respinto da un Tornado               ##
## (tornado/deflect ha scritto la nuova velocità in Motion)         ##
######################################################################

tag @s add melon_cannon.turned
function arenaproject:skills/list/offensive/melon_cannon/read_motion
execute at @s run function arenaproject:skills/list/offensive/melon_cannon/face
