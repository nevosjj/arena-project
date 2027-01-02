######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/launch/wall ##
## Posizione: il centro del corpo, a un'altezza. Mezza larghezza    ##
## 0,3: guarda appena oltre i quattro lati, vicino agli spigoli     ##
######################################################################

execute unless block ~0.45 ~ ~0.28 #arenaproject:skills/raycast run return 1
execute unless block ~0.45 ~ ~-0.28 #arenaproject:skills/raycast run return 1
execute unless block ~-0.45 ~ ~0.28 #arenaproject:skills/raycast run return 1
execute unless block ~-0.45 ~ ~-0.28 #arenaproject:skills/raycast run return 1
execute unless block ~0.28 ~ ~0.45 #arenaproject:skills/raycast run return 1
execute unless block ~-0.28 ~ ~0.45 #arenaproject:skills/raycast run return 1
execute unless block ~0.28 ~ ~-0.45 #arenaproject:skills/raycast run return 1
execute unless block ~-0.28 ~ ~-0.45 #arenaproject:skills/raycast run return 1
return fail
