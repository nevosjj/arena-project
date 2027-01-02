##################################################################
## Chiamata da arenaproject:skills/activations/flow/marker      ##
## Esecutore, posizione e rotazione: il caster                  ##
## Il marker dell'abilità diventa il gancio (hook/*), con i     ##
## technical nei suoi data. L'incudine che si vede cavalca      ##
## l'ultimo pipistrello della corda (rope/*).                   ##
## Il vetro IN USO resta finché il gancio non si pianta (ready) ##
##################################################################

tag @s add grapple.owner
tag @s add grapple.holder
tag @s add grapple.active
tag @s remove grapple.armed

# Gancio
tag @e[type=marker,tag=grapple.marker,tag=!grapple.hook,distance=..2,limit=1,sort=nearest] add grapple.new
execute anchored eyes positioned ^ ^ ^ positioned ~ ~-0.3 ~ run tp @e[type=marker,tag=grapple.new,distance=..4,limit=1] ~ ~ ~
tag @e[type=marker,tag=grapple.new,distance=..4] add grapple.part
tag @e[type=marker,tag=grapple.new,distance=..4] add grapple.hook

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
function arenaproject:health/auxiliary/actionbar
