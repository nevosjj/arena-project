######################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/fly    ##
## Esecutore: l'evocazione | Volo troppo lungo (fuori dalla mappa): ##
## sparisce senza dividersi                                         ##
######################################################################

execute as @e[type=item,tag=broodmother.carrier] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run function arenaproject:summon/kill
execute as @e[type=spider,tag=broodmother.spider] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run function arenaproject:summon/kill
function arenaproject:summon/kill
