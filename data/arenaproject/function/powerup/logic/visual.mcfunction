####################################################################
## Chiamata da arenaproject:powerup/logic/appear                  ##
## Posizione: il marker della pozione                             ##
## Macro: arenaproject:match_data mode.powerups[tipo] (liquid)    ##
## Pozione fluttuante, 4 pezzi: ampolla di vetro, liquido (blocco ##
## del colore del tipo), collo di vetro, tappo di sughero.        ##
## Le altezze di partenza sono quelle basse di logic/bob          ##
####################################################################

summon block_display ~ ~ ~ {Tags:["powerup.visual","powerup.body"],block_state:{id:"minecraft:glass"},brightness:{sky:15,block:15},interpolation_duration:20,teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.25f,0.45f,-0.25f],scale:[0.5f,0.5f,0.5f]}}
$summon block_display ~ ~ ~ {Tags:["powerup.visual","powerup.liquid"],block_state:{id:"minecraft:$(liquid)"},brightness:{sky:15,block:15},interpolation_duration:20,teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.2f,0.49f,-0.2f],scale:[0.4f,0.34f,0.4f]}}
summon block_display ~ ~ ~ {Tags:["powerup.visual","powerup.neck"],block_state:{id:"minecraft:glass"},brightness:{sky:15,block:15},interpolation_duration:20,teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.12f,0.945f,-0.12f],scale:[0.24f,0.16f,0.24f]}}
summon block_display ~ ~ ~ {Tags:["powerup.visual","powerup.cork"],block_state:{id:"minecraft:stripped_jungle_wood"},brightness:{sky:15,block:15},interpolation_duration:20,teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.09f,1.05f,-0.09f],scale:[0.18f,0.14f,0.18f]}}
