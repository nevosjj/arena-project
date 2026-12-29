########################################################################################
## Chiamata da arenaproject:tick/skills                                               ##
## Esecutore, posizione e rotazione: il marker (il cono)                              ##
## Le fiamme ripercorrono la spirale di cenere in data.duration tick:                 ##
## è l'unico valore da cambiare (technical.duration in data/abilities/offensive).     ##
## Quello che è acceso resta acceso fino alla fine e colpisce ogni data.interval tick ##
########################################################################################

# Round finito
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/offensive/burning_breath/end

scoreboard players add @s ap.duration.offensive 1
scoreboard players remove @s ap.counter.offensive 1

# Punti accesi adesso: steps * tick passati / duration
function arenaproject:skills/list/offensive/burning_breath/load
execute store result storage arenaproject:game_memory tempFreezingBreath.elapsed int 1 run scoreboard players get @s ap.duration.offensive
data modify storage arenaproject:game_memory tempFreezingBreath.lit set compute default integer arenaproject:skills/burning_breath/lit

# Spirale già disegnata: fuoco e cenere
data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/burning_breath/refresh_start
function arenaproject:skills/list/offensive/burning_breath/flames/refresh

# Fronte delle fiamme
execute store result storage arenaproject:game_memory tempFreezingBreath.k int 1 run scoreboard players get @s ap.temp2
function arenaproject:skills/list/offensive/burning_breath/flames/front
execute store result score @s ap.temp2 run data get storage arenaproject:game_memory tempFreezingBreath.lit

# Suono, dal fronte
execute store result score @s ap.temp run compute default integer arenaproject:skills/burning_breath/phase
execute if score @s ap.temp matches 1 run function arenaproject:skills/list/offensive/burning_breath/point
execute if score @s ap.temp matches 1 run function arenaproject:skills/list/offensive/burning_breath/flames/crackle with storage arenaproject:game_memory tempFreezingBreath

# Danno e ustione nella parte accesa
execute if score @s ap.counter.offensive matches ..0 run function arenaproject:skills/list/offensive/burning_breath/damage/pulse

# Fine
execute store result score @s ap.temp run data get entity @s data.duration
data remove storage arenaproject:game_memory tempFreezingBreath
execute if score @s ap.duration.offensive >= @s ap.temp run function arenaproject:skills/list/offensive/burning_breath/end
