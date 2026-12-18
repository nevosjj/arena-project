##############################################################
## Chiamata da arenaproject:skills/activations/flow/marker  ##
## Esecutore e posizione: il caster                         ##
## Portale: il marker dell'abilità diventa il portale, dove ##
## sta il caster (anche a mezz'aria). Da qui alla fine lo   ##
## stesso tasto riattiva l'abilità: portal/press, chiamata  ##
## da arenaproject:skills/activations/types/support         ##
##############################################################

# Portale
execute as @e[type=marker,tag=portal.marker,tag=!portal.ready,distance=..2,limit=1,sort=nearest] run function arenaproject:skills/list/support/portal/setup with entity @s data

# Stato del caster. Il tasto va rilasciato prima di poter riattivare (portal.armed, da portal/tick)
tag @s add portal.active
tag @s remove portal.armed
scoreboard players set @s ap.portal.hold 5

# Oggetto di riattivazione al posto del vetro IN USO
function arenaproject:skills/restore/reactivation {itemIndex:2,itemDye:"minecraft:green_dye",itemNameColor:"dark_green",skillTYPE_txt:"support"}

function arenaproject:health/auxiliary/actionbar
