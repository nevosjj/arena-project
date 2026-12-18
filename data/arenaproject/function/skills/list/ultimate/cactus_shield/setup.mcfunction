######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/init ##
## Esecutore e posizione: il caster                                 ##
## Macro: data del marker (duration, readyDelay)                    ##
## Punteggi del caster:                                             ##
## ap.cactus.time   -> tick rimasti                                 ##
## ap.cactus.spines -> danni accumulati nelle spine                 ##
## ap.cactus.pulse  -> tick alla prossima crescita                  ##
## ap.cactus.hold   -> prima del fiore: tick al fiore.              ##
##                     Dopo: tick senza premere il tasto            ##
######################################################################

$scoreboard players set @s ap.cactus.time $(duration)
$scoreboard players set @s ap.cactus.hold $(readyDelay)
scoreboard players set @s ap.cactus.spines 0
scoreboard players set @s ap.cactus.pulse 10
tag @s remove cactus_shield.ready
tag @s remove cactus_shield.armed
tag @s add cactus_shield.active

# Spine: tre giri da 5, sfalsati. Non salgono oltre il petto, per non coprire la visuale
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:0,y:0.62,z:0.247,qx:0.777,qw:0.629}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:72,y:0.62,z:0.247,qx:0.777,qw:0.629}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:144,y:0.62,z:0.247,qx:0.777,qw:0.629}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:216,y:0.62,z:0.247,qx:0.777,qw:0.629}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:288,y:0.62,z:0.247,qx:0.777,qw:0.629}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:24,y:0.975,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:96,y:0.975,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:168,y:0.975,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:240,y:0.975,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:312,y:0.975,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:48,y:1.275,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:120,y:1.275,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:192,y:1.275,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:264,y:1.275,z:0.2,qx:0.7071,qw:0.7071}
function arenaproject:skills/list/ultimate/cactus_shield/spine {yaw:336,y:1.275,z:0.2,qx:0.7071,qw:0.7071}
scoreboard players operation @e[type=block_display,tag=cactus_shield.new] ap.ID = @s ap.ID
tag @e[type=block_display,tag=cactus_shield.new] remove cactus_shield.new
