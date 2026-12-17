####################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/deflect ##
## Esecutore e posizione: il proiettile                           ##
## Macro: dx, dy, dz (direzione), offset (gradi), motion          ##
####################################################################

$execute facing ~$(dx) ~$(dy) ~$(dz) rotated ~$(offset) ~ run function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}
