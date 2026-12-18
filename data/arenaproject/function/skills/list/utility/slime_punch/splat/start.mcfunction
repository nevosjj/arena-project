##################################################################
## Chiamata da slime_punch/flight/impact_wall                   ##
## Esecutore: il marker | Posizione: la vittima                 ##
## Rotazione: la direzione del volo                             ##
## Cerca il punto del muro davanti alla vittima, dal petto agli ##
## spigoli: il primo raggio che lo trova fa lo schizzo          ##
##################################################################

execute positioned ~ ~1 ~ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ~ ~1.5 ~ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ~ ~0.6 ~ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ~ ~0.1 ~ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^0.28 ^1 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^-0.28 ^1 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^0.28 ^0.1 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^-0.28 ^0.1 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^0.28 ^1.7 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
execute positioned ^-0.28 ^1.7 ^ if function arenaproject:skills/list/utility/slime_punch/splat/aim run return 1
