###################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/fly ##
## Esecutore: il gancio | Posizione: 0,9 più in basso (il        ##
## targeting misura dai piedi)                                   ##
## Il nemico più vicino entro range: lo aggancia, o il gancio si ##
## spezza sulla guardia di Disarmo (grapple.parried). Le         ##
## evocazioni le attraversa (ignoreSummons)                      ##
###################################################################

function arenaproject:skills/auxiliary/targeting/select_enemies_single with entity @s data
execute if entity @a[tag=target.selected,tag=disarm.guard] run tag @s add grapple.parried
execute unless entity @s[tag=grapple.parried] if entity @a[tag=target.selected] run function arenaproject:skills/list/utility/grapple/hook/catch with entity @s data
execute as @a[tag=target.selected,tag=disarm.guard] at @s run playsound item.shield.block player @a ~ ~ ~ 2 1.3
execute as @a[tag=target.selected,tag=disarm.guard] at @s run particle crit ~ ~1.1 ~ 0.4 0.4 0.4 0.5 25 force
function arenaproject:skills/auxiliary/targeting/clear
