###########################################################
## Chiamata da animation/deaths/balloon/tick             ##
## Esecutore e posizione: il marker                      ##
## Ultimo scatto, in faccia a chi ha ucciso. Restituisce ##
## 1 se parte, fail se non c'è un uccisore (o è lontano) ##
###########################################################

execute unless data entity @s data.killer run return fail
return run function arenaproject:animation/deaths/balloon/dash_to with entity @s data
