#######################################################
## Chiamata da arenaproject:effects/disarm/sword/fly ##
## Esecutore: la spada | Macro: disarm_fly (x, y, z) ##
#######################################################

$tp @s $(x) $(y) $(z)
$particle crit $(x) $(y) $(z) 0.05 0.05 0.05 0 1 force
