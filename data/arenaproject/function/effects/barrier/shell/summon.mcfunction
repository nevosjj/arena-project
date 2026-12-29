#############################################################################
## Chiamata da arenaproject:effects/barrier/apply                          ##
## Esecutore e posizione: il giocatore | Macro: ID                         ##
## Guscio di vetro giallo attorno al corpo, solo display (nessuna hitbox): ##
## - vetro: un item_display, nasce minuscolo e si apre (shell/open)        ##
## - 4 pareti di luce trasparenti, una per lato: si accendono dal lato     ##
##   del colpo (shell/hit)                                                 ##
## Vetro e testi si disegnano solo dal lato esterno: chi è dentro non li   ##
## vede. Il guscio non gira col giocatore                                  ##
#############################################################################

$function arenaproject:effects/barrier/shell/remove {ID:$(ID)}

$summon item_display ~ ~ ~ {Tags:["barrier.part","barrier.glass","barrier.seed","barrier.new"],teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:yellow_stained_glass",count:1},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1f,0f],scale:[0.05f,0.05f,0.05f]},data:{ID:$(ID)}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.wall","barrier.new"],Rotation:[0f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:" ",background:16774064,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.116f,0.02f,0.592f],scale:[9.28f,8.32f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.wall","barrier.new"],Rotation:[90f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:" ",background:16774064,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.116f,0.02f,0.592f],scale:[9.28f,8.32f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.wall","barrier.new"],Rotation:[180f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:" ",background:16774064,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.116f,0.02f,0.592f],scale:[9.28f,8.32f,1f]}}
summon text_display ~ ~ ~ {Tags:["barrier.part","barrier.wall","barrier.new"],Rotation:[270f,0f],teleport_duration:1,brightness:{sky:15,block:15},text:" ",background:16774064,\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.116f,0.02f,0.592f],scale:[9.28f,8.32f,1f]}}

$scoreboard players set @e[tag=barrier.new,distance=..1] ap.ID $(ID)
tag @e[tag=barrier.new,distance=..1] remove barrier.new
