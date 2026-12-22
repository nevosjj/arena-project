###########################################################
## Chiamata da animation/deaths/impaled/tick             ##
## Esecutore e posizione: il marker                      ##
## La stalagmite spunta in 3 tick, la testa ricade sulla ##
## punta                                                 ##
###########################################################

execute as @e[type=block_display,tag=death.imp_spike,distance=..0.1] run function arenaproject:animation/deaths/impaled/spike {t:42,d:3}
function arenaproject:animation/deaths/impaled/heads {y:3.65,d:3}
particle block{block_state:"minecraft:dripstone_block"} ~ ~0.2 ~ 0.4 0.1 0.4 0 40 force
particle dust_plume ~ ~0.2 ~ 0.4 0.1 0.4 0.03 15 force
playsound block.pointed_dripstone.land player @a ~ ~ ~ 2 0.6
playsound block.dripstone_block.break player @a ~ ~ ~ 2 0.5
playsound entity.evoker_fangs.attack player @a ~ ~ ~ 1.2 0.7
