###############################################################
## Chiamata da arenaproject:animation/deaths/general/actor   ##
## Esecutore e posizione: la testa                           ##
## Il volo lo fa il gioco: qui si riconoscono i rimbalzi dal ##
## cambio di velocità, si gira la testa e si conta la vita.  ##
## A fine partita match/end/reset_scores toglie i punteggi:  ##
## restano 50 tick, così scoppia prima dello stand (3s)      ##
###############################################################

# Vita
execute unless score @s ap.animation matches 0.. run scoreboard players set @s ap.animation 50
scoreboard players remove @s ap.animation 1
execute if score @s ap.animation matches ..0 run return run function arenaproject:animation/deaths/standard/burst
# Caduta fuori dalla mappa
execute if dimension arenaproject:world if entity @s[y=-190,dy=200] run return run function arenaproject:animation/deaths/standard/burst
execute if entity @s[y=-240,dy=200] run return run function arenaproject:animation/deaths/standard/burst

# Velocità
execute store result score @s ap.motion.x2 run data get entity @s Motion[0] 1000
execute store result score @s ap.motion.y2 run data get entity @s Motion[1] 1000
execute store result score @s ap.motion.z2 run data get entity @s Motion[2] 1000

# Rimbalzo: cambio di velocità, gravità esclusa (da fermo a terra vale 80). Al primo tick manca la velocità di prima
scoreboard players set @s ap.temp 0
execute if score @s ap.motion.x1 = @s ap.motion.x1 store result score @s ap.temp run compute entity @s integer arenaproject:animation/head/impact
scoreboard players operation @s ap.motion.x1 = @s ap.motion.x2
scoreboard players operation @s ap.motion.y1 = @s ap.motion.y2
scoreboard players operation @s ap.motion.z1 = @s ap.motion.z2
execute if score @s ap.temp matches 200.. run function arenaproject:animation/deaths/standard/bounce

# Scia di polvere in volo
execute unless entity @s[nbt={OnGround:1b}] run particle poof ~ ~0.3 ~ 0.05 0.05 0.05 0.01 1 force

# Rotazione, ogni 2 tick
execute store result score @s ap.temp2 run compute entity @s integer {type:"minecraft:mod",left:{type:"minecraft:score",score:"ap.animation",target:{type:"context",target:"this"},fallback:0},right:2}
execute if score @s ap.temp2 matches 0 unless entity @s[tag=death.head_still] run function arenaproject:animation/deaths/standard/rotate
