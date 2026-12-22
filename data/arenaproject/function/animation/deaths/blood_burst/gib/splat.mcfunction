##############################################################
## Chiamata da blood_burst/gib/tick || blood_burst/gib/land ##
## Esecutore e posizione: un pezzo che sbatte               ##
## Suono viscido e crudo, schizzo di sangue                 ##
##############################################################

playsound entity.slime.squish player @a ~ ~ ~ 1 0.6
playsound block.honey_block.place player @a ~ ~ ~ 0.9 0.7
particle block{block_state:"minecraft:redstone_block"} ~ ~0.1 ~ 0.15 0.05 0.15 0 8 force
particle dust{color:[0.5,0.0,0.02],scale:1.4} ~ ~0.1 ~ 0.15 0.05 0.15 0 6 force
