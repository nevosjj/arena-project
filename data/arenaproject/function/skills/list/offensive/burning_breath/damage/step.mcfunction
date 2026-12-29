###############################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/damage/walk ##
## Macro: z (distanza sull'asse), range (raggio del cono in quel punto)      ##
###############################################################################

$execute positioned ^ ^ ^$(z) as @e[tag=target.selected,distance=..$(range)] run function arenaproject:skills/list/offensive/burning_breath/damage/hit
