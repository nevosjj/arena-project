####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/route     ##
## Esecutore, posizione e rotazione: il giocatore                 ##
## Il gancio è un marker (hook/tick). L'incudine che si vede      ##
## cavalca l'ultimo pipistrello della corda (rope/*).             ##
## I numeri sono nei suoi data: nell'abilità vera andranno in     ##
## data/abilities/utility. motion, lift e gravity come il         ##
## Cannone di Meloni; window = tick per riattivare; rope =        ##
## lunghezza massima della corda; speed = blocchi a tick del volo ##
####################################################################

tag @s add grapple.owner
tag @s add grapple.holder

# Gancio
execute anchored eyes positioned ^ ^ ^ positioned ~ ~-0.3 ~ run summon marker ~ ~ ~ {Tags:["grapple.part","grapple.hook","grapple.new"],\
    data:{motion:11,lift:190,gravity:30,duration:60,window:160,rope:50,speed:1.3f}}

# Corda: 5 tratti da 10 blocchi, dal giocatore al gancio (un guinzaglio si spezza oltre i 12)
function arenaproject:skills/list/utility/grapple/rope/link {at:10}
function arenaproject:skills/list/utility/grapple/rope/link {at:20}
function arenaproject:skills/list/utility/grapple/rope/link {at:30}
function arenaproject:skills/list/utility/grapple/rope/link {at:40}
function arenaproject:skills/list/utility/grapple/rope/link {at:50}
execute as @e[type=bat,tag=grapple.holder,limit=1] run function arenaproject:skills/list/utility/grapple/rope/anvil
tag @e[type=bat,tag=grapple.holder] remove grapple.holder

# Feedback
playsound item.crossbow.shoot player @a ~ ~ ~ 1.5 0.6
playsound entity.fishing_bobber.throw player @a ~ ~ ~ 1.5 0.6
playsound item.armor.equip_chain player @a ~ ~ ~ 1.5 0.8

# Lancio
execute as @e[type=marker,tag=grapple.new,distance=..4,limit=1] positioned as @s run function arenaproject:skills/list/utility/grapple/hook/setup with entity @s data
tag @s remove grapple.owner
