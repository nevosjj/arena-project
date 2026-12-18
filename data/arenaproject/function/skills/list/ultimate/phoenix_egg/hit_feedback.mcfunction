#################################################
## Chiamata da arenaproject:summon/hit         ##
## Esecutore e posizione: l'evocazione colpita ##
#################################################

playsound block.sniffer_egg.crack player @a ~ ~ ~ 2 1
playsound entity.blaze.hurt player @a ~ ~ ~ 1 1.2
particle block{block_state:"minecraft:magma_block"} ~ ~0.6 ~ 0.25 0.3 0.25 0 8 force
