#################################################################
## Chiamata da grapple/hook/attach || grapple/hook/catch       ##
## Esecutore: il caster | Macro: time (tick per riattivare)    ##
## Il gancio ha preso: l'oggetto di riattivazione al posto del ##
## vetro IN USO. Il tasto richiama grapple/press.              ##
## Chi sta ancora premendo dal lancio deve prima rilasciare:   ##
## ap.grapple.hold a 0 dà grapple.armed (hook/wait)            ##
## ap.grapple.presses: tick premuti prima di allora            ##
#################################################################

$scoreboard players set @s ap.duration.utility $(time)
scoreboard players set @s ap.grapple.hold 5
scoreboard players set @s ap.grapple.presses 0
tag @s remove grapple.armed
function arenaproject:skills/restore/reactivation {itemIndex:1,itemDye:"minecraft:yellow_dye",itemNameColor:"yellow",skillTYPE_txt:"utility"}
function arenaproject:health/auxiliary/actionbar
