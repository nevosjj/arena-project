##########################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/tick   ##
## Esecutore e posizione: il marker | Rotazione: il cono                ##
## Colpo delle fiamme: areaPower e ustione a chi sta nella parte accesa ##
##########################################################################

execute store result score @s ap.counter.offensive run data get entity @s data.interval

# Niente di acceso (possibile solo all'inizio di durate molto lunghe)
execute if score @s ap.temp2 matches ..0 run return 0

# Ustione dietro un muro: stessa riduzione del danno
data modify storage arenaproject:game_memory tempFreezingBreath.power set from entity @s data.healCut
data modify storage arenaproject:game_memory tempFreezingBreath.healCutDown set compute default integer arenaproject:skills/freeze_breath/power_down

# Il cono arriva fin dove è acceso
data modify storage arenaproject:game_memory tempFreezingBreath.power set from entity @s data.areaPower
data modify storage arenaproject:game_memory tempFreezingBreath.steps set from storage arenaproject:game_memory tempFreezingBreath.lit
data modify storage arenaproject:game_memory tempFreezingBreath.burn set value 1b
function arenaproject:skills/list/offensive/burning_breath/damage/sweep
