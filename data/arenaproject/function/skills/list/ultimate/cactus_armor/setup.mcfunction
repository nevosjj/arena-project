#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/init ##
## Esecutore e posizione: il caster                                ##
## Macro: data del marker (duration, readyDelay)                   ##
## Punteggi del caster:                                            ##
## ap.cactus.time   -> tick rimasti                                ##
## ap.cactus.spines -> danni accumulati nelle spine                ##
## ap.cactus.pulse  -> tick alla prossima crescita                 ##
## ap.cactus.hold   -> prima del fiore: tick al fiore.             ##
##                     Dopo: tick senza premere il tasto           ##
#####################################################################

$scoreboard players set @s ap.cactus.time $(duration)
$scoreboard players set @s ap.cactus.hold $(readyDelay)
scoreboard players set @s ap.cactus.spines 0
scoreboard players set @s ap.cactus.pulse 10
tag @s remove cactus_armor.ready
tag @s remove cactus_armor.armed
tag @s add cactus_armor.active

# Armatura verde
function arenaproject:outfit/cactus

# Due cactus sospesi dietro le spalle, fuori dalla visuale. Il tronco spunta subito,
# i bracci con i danni accumulati (cactus_armor/stretch)
# Cactus sinistro
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus",cx:0.78,cy:1.1,cz:-0.6,x:0.635,z:-0.744,w:0.289,h:0.289,d:0.289}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus",cx:0.78,cy:1.389,cz:-0.6,x:0.635,z:-0.744,w:0.289,h:0.289,d:0.289}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l1",block:"cactus",cx:1.01,cy:1.27,cz:-0.6,x:0.899,z:-0.668,w:0.221,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l1",block:"cactus",cx:1.052,cy:1.406,cz:-0.6,x:0.984,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l2",block:"cactus",cx:0.55,cy:1.372,cz:-0.6,x:0.44,z:-0.668,w:0.221,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l2",block:"cactus",cx:0.508,cy:1.508,cz:-0.6,x:0.44,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l3",block:"cactus",cx:1.052,cy:1.542,cz:-0.6,x:0.984,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l4",block:"cactus",cx:0.508,cy:1.644,cz:-0.6,x:0.44,z:-0.668,w:0.136,h:0.136,d:0.136}
# Cactus destro
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus",cx:-0.78,cy:1.1,cz:-0.6,x:-0.925,z:-0.744,w:0.289,h:0.289,d:0.289}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"seed",block:"cactus",cx:-0.78,cy:1.389,cz:-0.6,x:-0.925,z:-0.744,w:0.289,h:0.289,d:0.289}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l1",block:"cactus",cx:-1.01,cy:1.27,cz:-0.6,x:-1.12,z:-0.668,w:0.221,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l1",block:"cactus",cx:-1.052,cy:1.406,cz:-0.6,x:-1.12,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l2",block:"cactus",cx:-0.55,cy:1.372,cz:-0.6,x:-0.661,z:-0.668,w:0.221,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l2",block:"cactus",cx:-0.508,cy:1.508,cz:-0.6,x:-0.576,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l3",block:"cactus",cx:-1.052,cy:1.542,cz:-0.6,x:-1.12,z:-0.668,w:0.136,h:0.136,d:0.136}
function arenaproject:skills/list/ultimate/cactus_armor/part {stage:"l4",block:"cactus",cx:-0.508,cy:1.644,cz:-0.6,x:-0.576,z:-0.668,w:0.136,h:0.136,d:0.136}

# Già girati come il caster
execute at @s as @e[type=block_display,tag=cactus_armor.new] run tp @s ~ ~ ~ ~ 0
scoreboard players operation @e[type=block_display,tag=cactus_armor.new] ap.ID = @s ap.ID
tag @e[type=block_display,tag=cactus_armor.new] remove cactus_armor.new
