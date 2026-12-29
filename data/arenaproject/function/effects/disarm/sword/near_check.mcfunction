########################################################
## Chiamata da arenaproject:effects/disarm/sword/near ##
## Posizione: il giocatore | Macro: disarm_tick (ID)  ##
########################################################

$return run execute if entity @e[type=item_display,tag=disarm.sword,tag=disarm.landed,scores={ap.ID=$(ID)},distance=..1.2]
