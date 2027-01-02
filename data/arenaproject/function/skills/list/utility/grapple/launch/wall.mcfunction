##############################################################
## Chiamata da grapple/launch/tick || grapple/drag/tick     ##
## Esecutore e posizione: chi vola, fermo                   ##
## 1 se ha un blocco accanto, a qualsiasi altezza del corpo ##
##############################################################

execute positioned ~ ~0.1 ~ if function arenaproject:skills/list/utility/grapple/launch/wall_side run return 1
execute positioned ~ ~0.9 ~ if function arenaproject:skills/list/utility/grapple/launch/wall_side run return 1
execute positioned ~ ~1.7 ~ if function arenaproject:skills/list/utility/grapple/launch/wall_side run return 1
return fail
