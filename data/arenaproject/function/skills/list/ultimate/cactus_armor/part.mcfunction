#########################################################################
## Chiamata da cactus_armor/setup || cactus_armor/bloom                ##
## Posizione: il caster                                                ##
## Macro: stage (seed: spunta da solo; l1-l4: aspetta il suo livello), ##
## block, cx cy cz (centro della base), x z (angolo), w h d (misure).  ##
## Coordinate rispetto al giocatore: +x sinistra, -z dietro.           ##
## Un pezzo di cactus, minuscolo: le misure vere stanno in data.grown  ##
## (cactus_armor/open)                                                 ##
#########################################################################

$summon block_display ~ ~ ~ {Tags:["cactus_armor.part","cactus_armor.bud","cactus_armor.$(stage)","cactus_armor.new"],teleport_duration:2,interpolation_duration:5,block_state:{id:"minecraft:$(block)"},data:{grown:{translation:[$(x)f,$(cy)f,$(z)f],scale:[$(w)f,$(h)f,$(d)f]}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[$(cx)f,$(cy)f,$(cz)f],scale:[0.01f,0.01f,0.01f]}}
