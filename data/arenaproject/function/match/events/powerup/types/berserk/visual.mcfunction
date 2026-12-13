################################################################
## Chiamata da arenaproject:match/events/powerup/logic/appear ##
## Posizione: il marker del potenziamento                     ##
## Cubo di magma fluttuante.                                  ##
################################################################

summon block_display ~ ~ ~ {Tags:["powerup.visual"],block_state:{id:"minecraft:magma_block"},brightness:{sky:15,block:15},interpolation_duration:20,teleport_duration:2,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.25f,0.45f,-0.25f],scale:[0.5f,0.5f,0.5f]}}
