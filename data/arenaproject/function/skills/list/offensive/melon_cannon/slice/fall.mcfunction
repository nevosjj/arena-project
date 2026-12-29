############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/slice/tick ##
## Esecutore: una fetta in aria                                           ##
## Dopo 12 tick cade dritta: resta entro 2 blocchi dal melone anche se si ##
## è rotto in alto. Nel vuoto (60 tick senza toccare terra) sparisce      ##
############################################################################

scoreboard players add @s ap.temp3 1
execute if score @s ap.temp3 matches 60.. run return run function arenaproject:skills/list/offensive/melon_cannon/remove
execute if score @s ap.temp3 matches 12 run scoreboard players set @s ap.motion.x1 0
execute if score @s ap.temp3 matches 12 run scoreboard players set @s ap.motion.z1 0

# Movimento (niente rimbalzo a terra: bounce 0)
scoreboard players remove @s ap.motion.y1 40
data modify storage arenaproject:game_memory melon_path set value {bounce:0}
data modify storage arenaproject:game_memory melon_path.body set from entity @s data.body
function arenaproject:skills/list/offensive/melon_cannon/physics/move
execute unless entity @s[tag=melon_cannon.floor] run function arenaproject:skills/list/offensive/melon_cannon/physics/move
data remove storage arenaproject:game_memory melon_path
tag @s remove melon_cannon.wall

# Atterrata
execute unless entity @s[tag=melon_cannon.floor] run return 0
tag @s remove melon_cannon.floor
tag @s add melon_cannon.landed
execute at @s run playsound block.slime_block.step player @a ~ ~ ~ 0.8 1.4
