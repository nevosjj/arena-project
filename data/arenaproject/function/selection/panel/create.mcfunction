##############################################################
## Chiamata da arenaproject:selection/panel/open            ##
## Esecutore: il giocatore | Macro: ID (ap.ID)              ##
## billboard center: sempre di fronte alla telecamera.      ##
## view_range minimo: lo vede solo chi ha gli occhi lì      ##
## (gli altri solo a 1-2 blocchi, secondo le loro opzioni). ##
## A 0.15 blocchi dagli occhi non entra mai nei muri, e     ##
## copre tutto lo schermo anche con il FOV al massimo       ##
##############################################################

# Già aperto: si è solo cambiata pagina
$execute if entity @e[type=block_display,tag=selection.panel,nbt={data:{ID:$(ID)}}] run return 0

$execute at @s anchored eyes positioned ^ ^ ^ run summon block_display ~ ~ ~ {Tags:["selection.panel"],data:{ID:$(ID)},block_state:"minecraft:black_concrete",billboard:"center",view_range:0.012f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.7f,-0.16f],scale:[1.8f,1.4f,0.01f]}}
