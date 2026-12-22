#############################################################
## Chiamata da animation/deaths/balloon/dash               ##
## Esecutore e posizione: il marker | Macro: killer (UUID) ##
## Mezzo blocco davanti ai suoi occhi, in 4 tick           ##
#############################################################

$execute at @a[nbt={UUID:$(killer)},limit=1,distance=..32] positioned ~ ~1.5 ~ positioned ^ ^ ^0.5 run return run function arenaproject:animation/deaths/balloon/move {d:4}
return fail
