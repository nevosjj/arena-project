#############################################################
## Chiamata da arenaproject:effects/stun/tick, ogni 3 tick ##
## Posizione: il giocatore stordito                        ##
## Macro: stun_halo (angle)                                ##
## Corona di rabbia sopra la testa: una particella alla    ##
## volta, 72° più in là. Durano 16 tick e salgono da sole, ##
## quindi se ne vedono circa 5 insieme (il client le fa    ##
## nascere mezzo blocco più in alto)                       ##
#############################################################

$execute rotated $(angle) 0 positioned ~ ~1.65 ~ run particle angry_villager ^ ^ ^0.5 0 0 0 0 1 force
