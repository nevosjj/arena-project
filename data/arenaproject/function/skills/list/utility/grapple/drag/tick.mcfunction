########################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/tick     ##
## Esecutore e posizione: il gancio | Macro: i suoi data (ID, victim) ##
## Si scontrano quando sono vicini, o quando si sono appena           ##
## incrociati (in un tick fanno anche 3 blocchi). Chi dei due         ##
## sbatte prima contro un muro resta stordito da solo                 ##
########################################################################

execute unless function arenaproject:skills/list/utility/grapple/hook/follow run return run function arenaproject:skills/list/utility/grapple/end with entity @s data
$execute if score @s ap.temp matches 3 as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/list/utility/grapple/launch/ground
$execute if score @s ap.temp matches 3 as @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] run function arenaproject:skills/list/utility/grapple/launch/ground

scoreboard players operation @s ap.counter = @s ap.temp3
function arenaproject:skills/list/utility/grapple/drag/measure with entity @s data
execute if score @s ap.temp matches 1 run scoreboard players operation @s ap.counter = @s ap.temp3

# Scontro
execute if score @s ap.temp3 matches ..1600 run return run function arenaproject:skills/list/utility/grapple/drag/impact with entity @s data
execute if score @s ap.temp3 matches ..4000 if score @s ap.temp3 > @s ap.counter run return run function arenaproject:skills/list/utility/grapple/drag/impact with entity @s data

# Muro in anticipo
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/launch/still
$execute unless entity @s[tag=grapple.steady] as @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/launch/still
$execute as @a[tag=grapple.stopped,scores={ap.ID=$(ID)},limit=1] at @s if function arenaproject:skills/list/utility/grapple/launch/wall run return run function arenaproject:skills/list/utility/grapple/launch/crash
$execute as @a[tag=grapple.stopped,scores={ap.ID=$(victim)},limit=1] at @s if function arenaproject:skills/list/utility/grapple/launch/wall run return run function arenaproject:skills/list/utility/grapple/launch/crash

# Mai incontrati
$execute if score @s ap.temp matches 50.. run return run function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}

$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run particle cloud ~ ~0.9 ~ 0.15 0.3 0.15 0.01 2 force
$execute at @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] run particle cloud ~ ~0.9 ~ 0.15 0.3 0.15 0.01 2 force
