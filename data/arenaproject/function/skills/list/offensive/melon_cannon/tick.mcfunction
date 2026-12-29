###############################################################################
## Chiamata da arenaproject:tick/skills || melon_cannon/setup                ##
## Esecutore e posizione: il melone | Macro: i suoi data (duration, gravity) ##
## Gravità, poi due mezzi passi (un controllo solo ogni blocco salterebbe    ##
## i nemici vicini). Si rompe su un nemico, al muro dopo i rimbalzi buoni    ##
## o a fine durata                                                           ##
###############################################################################

scoreboard players add @s ap.temp 1
$execute if score @s ap.temp matches $(duration).. run return run function arenaproject:skills/list/offensive/melon_cannon/burst with entity @s data

# Respinto da un Tornado: la nuova velocità è in Motion
execute if entity @s[tag=tornado.deflected,tag=!melon_cannon.turned] run function arenaproject:skills/list/offensive/melon_cannon/turned

# Movimento
$scoreboard players remove @s ap.motion.y1 $(gravity)
data modify storage arenaproject:game_memory melon_path.body set from entity @s data.body
data modify storage arenaproject:game_memory melon_path.bounce set from entity @s data.bounce
function arenaproject:skills/list/offensive/melon_cannon/step
execute unless entity @s[tag=melon_cannon.broken] run function arenaproject:skills/list/offensive/melon_cannon/step
data remove storage arenaproject:game_memory melon_path

execute if entity @s[tag=melon_cannon.broken] at @s run return run function arenaproject:skills/list/offensive/melon_cannon/burst with entity @s data

# Velocità in Motion: la legge il Tornado
execute store result entity @s Motion[0] double 0.001 run scoreboard players get @s ap.motion.x1
execute store result entity @s Motion[1] double 0.001 run scoreboard players get @s ap.motion.y1
execute store result entity @s Motion[2] double 0.001 run scoreboard players get @s ap.motion.z1

# Rotolamento
scoreboard players remove @s ap.duration.offensive 1
execute if score @s ap.duration.offensive matches ..0 run function arenaproject:skills/list/offensive/melon_cannon/roll
