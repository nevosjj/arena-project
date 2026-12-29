#########################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/tick  ##
## Posizione: il marker | Macro: z (il fronte delle fiamme, sull'asse) ##
## Crepitio del fuoco, ogni refresh tick                               ##
#########################################################################

$execute positioned ^ ^ ^$(z) run playsound block.fire.ambient voice @a ~ ~ ~ 1.5 1.2
$execute positioned ^ ^ ^$(z) run playsound entity.blaze.burn voice @a ~ ~ ~ 1 1
