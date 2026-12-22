#################################################
## Chiamata da animation/deaths/balloon/tick   ##
## Esecutore e posizione: il marker, in faccia ##
## all'uccisore                                ##
## "Splat" morbido                             ##
#################################################

playsound entity.puffer_fish.flop player @a ~ ~ ~ 1.5 1.2
playsound entity.slime.squish player @a ~ ~ ~ 1 1.6
particle cloud ~ ~ ~ 0.15 0.15 0.15 0.03 8 force
