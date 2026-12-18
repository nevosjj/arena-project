#########################################################################
## Chiamata da arenaproject:tick/skills, PRIMA dello spruzzo: un       ##
## proiettile appena nato passa di qui dal tick dopo, già in volo      ##
## Esecutore e posizione: il proiettile                                ##
## Macro: i suoi data (color, distance = tick di volo)                 ##
## In volo: colpisce lungo il tratto fatto in questo tick              ##
## (squid_ink/sweep). A segno sparisce; a fine gittata o contro un     ##
## blocco diventa innocuo, cade e sparisce poco dopo (squid_ink/spent) ##
## ap.temp -> tick di volo, poi tick di caduta                         ##
#########################################################################

scoreboard players add @s ap.temp 1

# In caduta
execute if entity @s[tag=squid_ink.spent] if score @s ap.temp matches 5.. run return run function arenaproject:skills/list/offensive/squid_ink/projectile_end
execute if entity @s[tag=squid_ink.spent] run return 0

# Tratto di questo tick: da ap.motion.x1/y1/z1 (millesimi di blocco, all'inizio li scrive set_motion) a qui
execute store result storage arenaproject:game_memory ink_path.x double 0.001 run scoreboard players get @s ap.motion.x1
execute store result storage arenaproject:game_memory ink_path.y double 0.001 run scoreboard players get @s ap.motion.y1
execute store result storage arenaproject:game_memory ink_path.z double 0.001 run scoreboard players get @s ap.motion.z1
data modify storage arenaproject:game_memory ink_path.color set from entity @s data.color
function arenaproject:skills/list/offensive/squid_ink/sweep with storage arenaproject:game_memory ink_path
data remove storage arenaproject:game_memory ink_path

# A segno: sparisce subito
execute if entity @s[tag=squid_ink.hit] run return run function arenaproject:skills/list/offensive/squid_ink/projectile_end

# Contro un blocco, o fine gittata
execute if function arenaproject:skills/auxiliary/wall_check run return run function arenaproject:skills/list/offensive/squid_ink/spent
$execute if score @s ap.temp matches $(distance).. run return run function arenaproject:skills/list/offensive/squid_ink/spent

# Il prossimo tratto comincia da qui
execute store result score @s ap.motion.x1 run data get entity @s Pos[0] 1000
execute store result score @s ap.motion.y1 run data get entity @s Pos[1] 1000
execute store result score @s ap.motion.z1 run data get entity @s Pos[2] 1000
