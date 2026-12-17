#################################################
## Chiamata da arenaproject:summon/hit         ##
## Esecutore e posizione: l'evocazione colpita ##
## Feedback quando una mucca viene colpita     ##
#################################################

playsound entity.cow.hurt neutral @a ~ ~ ~ 1 1.2
particle crit ~ ~0.7 ~ 0.2 0.2 0.2 0.1 4 force
