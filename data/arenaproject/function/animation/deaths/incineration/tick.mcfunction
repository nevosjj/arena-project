#############################################################
## Chiamata da arenaproject:animation/deaths/general/actor ##
## Esecutore e posizione: la testa                         ##
## Prima la caduta (fall), poi dal momento in cui si       ##
## conficca (stick, data.t riparte da 0) il fuoco (burn)   ##
#############################################################

function arenaproject:animation/deaths/general/clock
execute if entity @s[y=-240,dy=200] run return run function arenaproject:animation/deaths/general/remove
execute unless entity @s[tag=death.inc_landed] run return run function arenaproject:animation/deaths/incineration/fall
function arenaproject:animation/deaths/incineration/burn
