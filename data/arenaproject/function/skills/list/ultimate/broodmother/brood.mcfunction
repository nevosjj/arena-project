##########################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/destroyed  ##
## Esecutore e posizione: il ragno madre ucciso (tag broodmother.dying) ##
## Esplosione solo scenica (fumo, suoni da ragno), melodia              ##
## cupa (broodmother/dirge) e 3 figli lanciati verso gli                ##
## angoli di un triangolo, a partire da dove guardava la madre.         ##
## Dati dei figli in game_memory broodmother.child: quelli              ##
## della madre con i valori child*; salto più veloce del                ##
## childJumpSpeed% (provider skills/broodmother/child_jump)             ##
##########################################################################

# Esplosione
particle cloud ~ ~0.6 ~ 0.6 0.4 0.6 0.05 30 force
playsound entity.spider.death hostile @a ~ ~ ~ 2 0.5
playsound entity.generic.explode hostile @a ~ ~ ~ 0.7 0.6

# Melodia
summon marker ~ ~ ~ {Tags:["summon.part","broodmother.dirge"]}

# Dati dei figli
data modify storage arenaproject:game_memory broodmother.child set from entity @s data
data modify storage arenaproject:game_memory broodmother.child.poison set value 0b
data modify storage arenaproject:game_memory broodmother.child.power set from entity @s data.childPower
data modify storage arenaproject:game_memory broodmother.child.health set from entity @s data.childHealth
data modify storage arenaproject:game_memory broodmother.child.range set from entity @s data.childRange
data modify storage arenaproject:game_memory broodmother.child.width set from entity @s data.childWidth
data modify storage arenaproject:game_memory broodmother.child.height set from entity @s data.childHeight
data modify storage arenaproject:game_memory broodmother.child.scale set from entity @s data.childScale
data modify storage arenaproject:game_memory broodmother.child.spawnScale set from entity @s data.childScale
data modify storage arenaproject:game_memory broodmother.child.mob set from entity @s data.childMob
execute store result storage arenaproject:game_memory broodmother.child.jumpInterval int 1 run compute default integer arenaproject:skills/broodmother/child_jump
data modify storage arenaproject:game_memory broodmother.child.yaw set value 0f
execute store result storage arenaproject:game_memory broodmother.child.yaw float 1 run data get entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.dead_part,limit=1] Rotation[0]

# Figli
data modify storage arenaproject:game_memory broodmother.child.turn set value 0
function arenaproject:skills/list/ultimate/broodmother/child with storage arenaproject:game_memory broodmother.child
data modify storage arenaproject:game_memory broodmother.child.turn set value 120
function arenaproject:skills/list/ultimate/broodmother/child with storage arenaproject:game_memory broodmother.child
data modify storage arenaproject:game_memory broodmother.child.turn set value 240
function arenaproject:skills/list/ultimate/broodmother/child with storage arenaproject:game_memory broodmother.child

data remove storage arenaproject:game_memory broodmother.child
