####################################################
## Chiamata da animation/deaths/incineration/burn ##
## Esecutore e posizione: la testa sprofondata    ##
## Un filo di fumo, poi via tutto                 ##
####################################################

particle large_smoke ~ ~0.1 ~ 0.15 0.05 0.15 0.01 6 force
playsound block.fire.extinguish player @a ~ ~ ~ 0.8 0.8
function arenaproject:animation/deaths/general/remove
