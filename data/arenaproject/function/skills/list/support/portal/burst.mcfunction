################################################################
## Chiamata da arenaproject:skills/list/support/portal/travel ##
## Posizione: partenza e arrivo del teletrasporto             ##
## Feedback per tutti, nemici compresi                        ##
################################################################

playsound item.chorus_fruit.teleport player @a ~ ~ ~ 2 1
playsound entity.illusioner.mirror_move player @a ~ ~ ~ 1 1.3
particle reverse_portal ~ ~1 ~ 0.25 0.5 0.25 0.05 40 force
particle witch ~ ~1 ~ 0.3 0.5 0.3 0 15 force
