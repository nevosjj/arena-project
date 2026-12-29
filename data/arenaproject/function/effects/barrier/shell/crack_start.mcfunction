#################################################################################
## Chiamata da arenaproject:effects/barrier/shell/crack                        ##
## Esecutore e posizione: il vetro ancora intero | Macro: i suoi data (ID)     ##
## Due riquadri di crepe per parete, uno sopra l'altro: le texture dei blocchi ##
## che si rompono, come icone in un text_display                               ##
#################################################################################

tag @s add barrier.cracked
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_a","barrier.new"],Rotation:[0f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_4"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,-0.24f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_b","barrier.new"],Rotation:[0f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_5"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,0.8f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_b","barrier.new"],Rotation:[90f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_5"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,-0.24f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_a","barrier.new"],Rotation:[90f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_4"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,0.8f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_a","barrier.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_4"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,-0.24f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_b","barrier.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_5"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,0.8f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_b","barrier.new"],Rotation:[270f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_5"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,-0.24f,0.586f],scale:[5.8f,5.2f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.crack","barrier.crack_a","barrier.new"],Rotation:[270f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/destroy_stage_4"},background:0,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.145f,0.8f,0.586f],scale:[5.8f,5.2f,1f]}}
$scoreboard players set @e[type=text_display,tag=barrier.new,distance=..1] ap.ID $(ID)
tag @e[type=text_display,tag=barrier.new,distance=..1] remove barrier.new

playsound block.glass.break player @a ~ ~ ~ 1 1.7
playsound block.amethyst_cluster.hit player @a ~ ~ ~ 2 0.8
particle block{block_state:"minecraft:yellow_stained_glass"} ~ ~1.1 ~ 0.45 0.6 0.45 0 15 force
