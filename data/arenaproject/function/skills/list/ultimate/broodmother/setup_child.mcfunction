#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/child ##
## Esecutore: il figlio appena creato | Posizione: il suo posto    ##
## Rotazione: la direzione del lancio | Macro: childLaunch         ##
## Stesso bersaglio della madre. Finché non tocca terra è in       ##
## lancio (tag broodmother.launch): niente tag player_summon       ##
## (non si colpisce), niente salti né colpi, scia colorata.        ##
## L'item del lancio non è un proiettile (niente Tornado)          ##
#####################################################################

# Evocazione presa in carico
tag @s remove summon.new
tag @s remove player_summon
tag @s add broodmother.summon
tag @s add broodmother.child
tag @s add broodmother.launch
tag @s add broodmother.flying
data modify entity @s data set from storage arenaproject:game_memory broodmother.child
scoreboard players operation @s ap.target = @e[type=interaction,tag=broodmother.dying,limit=1] ap.target
scoreboard players set @s ap.counter.ultimate2 0

# Collegamento e ragno visivo
function arenaproject:skills/list/ultimate/broodmother/link
function arenaproject:skills/list/ultimate/broodmother/spider with entity @s data

# Item del lancio
summon item ~ ~ ~ {PickupDelay:32767,Invulnerable:1b,Age:-32768s,Tags:["summon.part","broodmother.carrier","broodmother.new_item"],Item:{id:"minecraft:string",count:1,components:{"minecraft:item_model":"minecraft:air"}}}
scoreboard players operation @e[type=item,tag=broodmother.new_item,distance=..0.1,limit=1] ap.summon.link = @s ap.summon.link
$execute as @e[type=item,tag=broodmother.new_item,distance=..0.1,limit=1] positioned as @s run function arenaproject:skills/auxiliary/set_motion {motion:$(childLaunch)}
tag @e[type=item,tag=broodmother.new_item] remove broodmother.new_item
