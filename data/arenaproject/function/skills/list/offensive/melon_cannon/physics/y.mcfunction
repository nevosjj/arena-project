##############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/physics/move ##
## Esecutore e posizione: il melone o una fetta                             ##
## Macro: d (passo), face, side, snap (ingombro, vedi melon_cannon/setup)   ##
## Asse Y: pavimento o soffitto. La velocità si inverte e cala a            ##
## bounce per cento; quando è quasi ferma resta a terra                     ##
##############################################################################

# Libero: i 4 punti della faccia davanti
$execute positioned ~ ~$(d) ~ if block ~$(side) ~$(face) ~$(side) #arenaproject:skills/raycast if block ~$(side) ~$(face) ~-$(side) #arenaproject:skills/raycast if block ~-$(side) ~$(face) ~$(side) #arenaproject:skills/raycast if block ~-$(side) ~$(face) ~-$(side) #arenaproject:skills/raycast run return run tp @s ~ ~ ~

# Bloccato: si appoggia al blocco
$execute positioned ~ ~$(d) ~ positioned ~ ~$(face) ~ align y positioned ~ ~$(snap) ~ run tp @s ~ ~ ~

execute if score @s ap.motion.y1 matches ..-1 run tag @s add melon_cannon.floor
execute store result score @s ap.motion.y1 run compute entity @s integer arenaproject:skills/melon_cannon/rebound
execute if score @s ap.motion.y1 matches -80..80 run scoreboard players set @s ap.motion.y1 0
