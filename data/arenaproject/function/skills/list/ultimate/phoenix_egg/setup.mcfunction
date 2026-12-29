####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/init ##
## Esecutore e posizione: l'evocazione appena creata              ##
## Macro: i suoi data (duration)                                  ##
## Punteggi dell'evocazione:                                      ##
## ap.counter.ultimate  -> tick di vita rimasti                   ##
## ap.counter.ultimate2 -> tick alla rinascita (solo in attesa)   ##
## ap.animation         -> ciclo di 60 tick (movimento, impulsi)  ##
## ap.melody.phoenix    -> melodia dell'evocazione (melody)       ##
## L'uovo è fatto di 5 block_display impilati, dal basso:         ##
## terracotta grigia, magma (il più grande, più largo che         ##
## alto), terracotta, grigio chiaro, bianca (la punta)            ##
####################################################################

# Evocazione presa in carico
tag @s remove summon.new
$scoreboard players set @s ap.counter.ultimate $(duration)
scoreboard players set @s ap.animation 0

# Uovo (rotazione e ondeggiamento li interpola il client: teleport_duration, vedi phoenix_egg/spin)
summon block_display ~ ~ ~ {Tags:["summon.part","phoenix_egg.part","phoenix_egg.part_new"],teleport_duration:5,block_state:{id:"minecraft:gray_terracotta"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.28f,0f,-0.28f],scale:[0.56f,0.2f,0.56f]}}
summon block_display ~ ~ ~ {Tags:["summon.part","phoenix_egg.part","phoenix_egg.part_new"],teleport_duration:5,brightness:{sky:15,block:15},block_state:{id:"minecraft:magma_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0.2f,-0.4f],scale:[0.8f,0.5f,0.8f]}}
summon block_display ~ ~ ~ {Tags:["summon.part","phoenix_egg.part","phoenix_egg.part_new"],teleport_duration:5,block_state:{id:"minecraft:terracotta"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.33f,0.7f,-0.33f],scale:[0.66f,0.2f,0.66f]}}
summon block_display ~ ~ ~ {Tags:["summon.part","phoenix_egg.part","phoenix_egg.part_new"],teleport_duration:5,block_state:{id:"minecraft:light_gray_terracotta"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.24f,0.9f,-0.24f],scale:[0.48f,0.17f,0.48f]}}
summon block_display ~ ~ ~ {Tags:["summon.part","phoenix_egg.part","phoenix_egg.part_new"],teleport_duration:5,block_state:{id:"minecraft:white_terracotta"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.14f,1.07f,-0.14f],scale:[0.28f,0.13f,0.28f]}}

# Pezzi collegati all'uovo dallo score ap.ID
scoreboard players operation @e[type=block_display,tag=phoenix_egg.part_new,distance=..0.1] ap.ID = @s ap.ID
tag @e[type=block_display,tag=phoenix_egg.part_new,distance=..0.1] remove phoenix_egg.part_new

# Feedback (la melodia la fa avanzare phoenix_egg/tick)
scoreboard players set @s ap.melody.phoenix 0
playsound item.bucket.fill_lava player @a ~ ~ ~ 2 1
playsound entity.zombie.destroy_egg player @a ~ ~ ~ 2 1
particle flame ~ ~0.6 ~ 0.3 0.4 0.3 0.03 20 force
particle large_smoke ~ ~0.6 ~ 0.3 0.4 0.3 0.02 8 force

# Pronto (tick in arenaproject:tick/skills)
tag @s add phoenix_egg.summon
