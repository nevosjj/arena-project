################################################################
## Chiamata da arenaproject:lobby/register/manual/type,       ##
## poi da sé stessa                                           ##
## Macro: arenaproject:manual type (color, kind)              ##
## Consuma arenaproject:manual left: una scheda per           ##
## abilità, con i testi di display, nella scheda del suo tipo ##
################################################################

execute unless data storage arenaproject:manual left[0] run return 0
data modify storage nevlobby:games list[-1].manual.sections[0].entries[-1].entries append from storage arenaproject:manual left[0].display
$data modify storage nevlobby:games list[-1].manual.sections[0].entries[-1].entries[-1].color set value "$(color)"
$data modify storage nevlobby:games list[-1].manual.sections[0].entries[-1].entries[-1].kind set value "$(kind)"
data remove storage arenaproject:manual left[0]
function arenaproject:lobby/register/manual/ability with storage arenaproject:manual type
