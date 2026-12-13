##########################################################
## Chiamata da arenaproject:selection/dialog/after_pick ##
## Esecutore: il giocatore con tutti e 4 i tipi scelti  ##
## Chiude il dialog; si può ancora cambiare dall'NPC    ##
##########################################################

function arenaproject:selection/dialog/release
title @s actionbar [{text:"Selezione completa! ",color:"gold"},{text:"Puoi cambiarla dall'NPC.",color:"gray"}]
playsound entity.player.levelup ui @s ~ ~ ~ 1 1.5
