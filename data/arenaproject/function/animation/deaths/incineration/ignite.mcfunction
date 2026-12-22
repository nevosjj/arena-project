###########################################################
## Chiamata da animation/deaths/incineration/burn        ##
## Esecutore e posizione: la testa conficcata            ##
## Divampa: vampata di fiamme, lava e fumo. Niente fuoco ##
## block_display (copriva la testa): solo particelle     ##
###########################################################

particle flame ~ ~0.4 ~ 0.3 0.4 0.3 0.08 60 force
particle lava ~ ~0.3 ~ 0.2 0.2 0.2 0 12 force
particle large_smoke ~ ~0.6 ~ 0.2 0.3 0.2 0.03 10 force
playsound item.firecharge.use player @a ~ ~ ~ 1.8 0.8
playsound entity.blaze.shoot player @a ~ ~ ~ 1.2 0.6
playsound block.fire.ambient player @a ~ ~ ~ 2 1
