###############################################
## Chiamata da animation/deaths/balloon/tick ##
## Esecutore e posizione: il marker, a terra ##
## Squittio della testa raggrinzita          ##
###############################################

playsound entity.bat.ambient player @a ~ ~ ~ 1 1.7
playsound entity.puffer_fish.flop player @a ~ ~ ~ 1 0.8
particle poof ~ ~ ~ 0.15 0.05 0.15 0.01 5 force
