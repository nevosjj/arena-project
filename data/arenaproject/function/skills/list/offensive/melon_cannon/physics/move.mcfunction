##############################################################################
## Chiamata da melon_cannon/step || melon_cannon/slice/fall                 ##
## Esecutore: il melone o una fetta                                         ##
## Storage arenaproject:game_memory melon_path: body (ingombro), bounce (%) ##
## Mezzo passo, un asse alla volta: ogni asse bloccato si riflette da solo, ##
## quindi non serve sapere da che parte guarda il muro. Lascia i tag        ##
## melon_cannon.wall (X o Z) e melon_cannon.floor (Y, verso il basso)       ##
##############################################################################

# X
execute if score @s ap.motion.x1 matches 1.. run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.plus
execute if score @s ap.motion.x1 matches ..-1 run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.minus
execute unless score @s ap.motion.x1 matches 0 store result storage arenaproject:game_memory melon_path.axis.d double 0.0005 run scoreboard players get @s ap.motion.x1
execute unless score @s ap.motion.x1 matches 0 at @s run function arenaproject:skills/list/offensive/melon_cannon/physics/x with storage arenaproject:game_memory melon_path.axis

# Z
execute if score @s ap.motion.z1 matches 1.. run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.plus
execute if score @s ap.motion.z1 matches ..-1 run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.minus
execute unless score @s ap.motion.z1 matches 0 store result storage arenaproject:game_memory melon_path.axis.d double 0.0005 run scoreboard players get @s ap.motion.z1
execute unless score @s ap.motion.z1 matches 0 at @s run function arenaproject:skills/list/offensive/melon_cannon/physics/z with storage arenaproject:game_memory melon_path.axis

# Y
execute if score @s ap.motion.y1 matches 1.. run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.plus
execute if score @s ap.motion.y1 matches ..-1 run data modify storage arenaproject:game_memory melon_path.axis set from storage arenaproject:game_memory melon_path.body.minus
execute unless score @s ap.motion.y1 matches 0 store result storage arenaproject:game_memory melon_path.axis.d double 0.0005 run scoreboard players get @s ap.motion.y1
execute unless score @s ap.motion.y1 matches 0 at @s run function arenaproject:skills/list/offensive/melon_cannon/physics/y with storage arenaproject:game_memory melon_path.axis
