##############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/physics/move ##
## Esecutore e posizione: il melone o una fetta                             ##
## Macro: d (passo), face, side, snap (ingombro, vedi melon_cannon/setup)   ##
## Asse X: muro, la velocità si inverte                                     ##
##############################################################################

# Libero: i 4 punti della faccia davanti
$execute positioned ~$(d) ~ ~ if block ~$(face) ~$(side) ~$(side) #arenaproject:skills/raycast if block ~$(face) ~$(side) ~-$(side) #arenaproject:skills/raycast if block ~$(face) ~-$(side) ~$(side) #arenaproject:skills/raycast if block ~$(face) ~-$(side) ~-$(side) #arenaproject:skills/raycast run return run tp @s ~ ~ ~

# Bloccato: si appoggia al blocco
$execute positioned ~$(d) ~ ~ positioned ~$(face) ~ ~ align x positioned ~$(snap) ~ ~ run tp @s ~ ~ ~

execute store result score @s ap.motion.x1 run compute entity @s integer arenaproject:skills/melon_cannon/flip_x
tag @s add melon_cannon.wall
