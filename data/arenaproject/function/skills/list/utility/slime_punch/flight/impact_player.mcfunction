##########################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/flight/step ##
## Esecutore: il marker | Posizione: la vittima                         ##
## Giocatore nemico: danno e stordimento a tutti e due. I giocatori     ##
## non si bloccano tra loro: la vittima si ferma con il tp              ##
##########################################################################

execute as @a[tag=slime_punch.target] run tp @s @s
execute at @a[tag=slime_punch.struck] run particle item_slime ~ ~1 ~ 0.4 0.5 0.4 0 40 force
execute at @a[tag=slime_punch.struck] run particle cloud ~ ~1 ~ 0.2 0.3 0.2 0.1 10 force
function arenaproject:skills/list/utility/slime_punch/flight/impact
