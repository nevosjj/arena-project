######################################################
## Chiamata da animation/deaths/impaled/tick        ##
## Esecutore e posizione: il marker                 ##
## La stalagmite rientra di scatto e si porta sotto ##
## terra la testa                                   ##
######################################################

execute as @e[type=block_display,tag=death.imp_spike,distance=..0.1] run function arenaproject:animation/deaths/impaled/spike {t:-42,d:4}
function arenaproject:animation/deaths/impaled/heads {y:-0.7,d:4}
particle block{block_state:"minecraft:dripstone_block"} ~ ~0.2 ~ 0.4 0.1 0.4 0 30 force
playsound block.dripstone_block.break player @a ~ ~ ~ 2 0.6
playsound block.pointed_dripstone.fall player @a ~ ~ ~ 1.5 0.6
