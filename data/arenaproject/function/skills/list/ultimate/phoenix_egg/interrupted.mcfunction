##############################################################
## Chiamata da arenaproject:health/deaths/health            ##
## Esecutore e posizione: un giocatore che stava rinascendo ##
## (phoenix_egg.rebirth) e muore davvero: uovo distrutto,   ##
## comando admin. L'avviso prende il posto di "Stai         ##
## rinascendo" (phoenix_egg/start). Suono solo per lui      ##
##############################################################

title @s times 0 35 5
title @s subtitle {"text":"ʀɪɴᴀꜱᴄɪᴛᴀ ɪɴᴛᴇʀʀᴏᴛᴛᴀ","color":"red","bold":true}
title @s title ""
playsound block.anvil.land ui @s ~ ~ ~ 1 1.8
