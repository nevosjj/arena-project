###############################################################
## Chiamata da arenaproject:match/overtime/ring/tick (appena ##
## uscito) || ring/step (ogni secondo, finché è fuori)       ##
## Esecutore: un giocatore fuori dall'anello                 ##
## Avviso, tolto subito al rientro (ring/inside)             ##
###############################################################

tag @s add overtime.outside
title @s times 0 25 0
title @s subtitle {"text":"ꜱᴇɪ ꜰᴜᴏʀɪ ᴅᴀʟʟᴀ ᴢᴏɴᴀ!","color":"dark_red","bold":true}
title @s title ""
