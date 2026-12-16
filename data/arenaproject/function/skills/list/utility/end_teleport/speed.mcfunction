###################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/end ##
## Esecutore: il marker "shadow.recursion"                       ##
## Macro: speedFactor (calcolato lì), duration                   ##
## +speedPower% di velocità per duration tick.                   ##
## Se è già attiva riparte (il modificatore si rimette)          ##
## Scala in end_teleport/remove (arenaproject:tick/skills)       ##
###################################################################

$scoreboard players set @p[tag=end_teleport.player] ap.end_teleport.counter $(duration)
tag @p[tag=end_teleport.player] add end_teleport.speed
execute as @p[tag=end_teleport.player] run attribute @s movement_speed modifier remove arenaproject:end_teleport/speed
$execute as @p[tag=end_teleport.player] run attribute @s movement_speed modifier add arenaproject:end_teleport/speed $(speedFactor) add_multiplied_base
execute as @p[tag=end_teleport.player] run function arenaproject:health/auxiliary/actionbar
