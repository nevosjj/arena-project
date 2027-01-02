################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/press ##
## Esecutore e posizione: il caster | Macro: ID               ##
## Comincia il volo: da solo verso un blocco (launch/start) o ##
## insieme al nemico agganciato (drag/start)                  ##
################################################################

$execute unless entity @e[type=marker,tag=grapple.hook,tag=grapple.set,tag=!grapple.pulling,scores={ap.ID=$(ID)}] run return fail

# Di nuovo IN USO, fino alla fine del volo
tag @s remove grapple.armed
scoreboard players reset @s ap.duration.utility
function arenaproject:skills/activations/flow/unavailable {hotbarIndex:1,skillTYPE_txt:"utility",glassItem:"orange_stained_glass_pane",glassName:"IN USO",glassColor:"gold"}
function arenaproject:head_text/ability {type:"utility",name:"grapple",entry:"display.recast"}

$tag @e[type=marker,tag=grapple.hook,scores={ap.ID=$(ID)},limit=1] add grapple.go
execute as @e[type=marker,tag=grapple.go] run function arenaproject:skills/list/utility/grapple/go
tag @e[type=marker,tag=grapple.go] remove grapple.go
function arenaproject:health/auxiliary/actionbar
