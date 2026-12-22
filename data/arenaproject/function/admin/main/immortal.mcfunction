##########################################################
## Chiamata da arenaproject:cmd (dialog)                ##
## /function arenaproject:admin/main/immortal           ##
## Esecutore: l'admin                                   ##
## Accende o spegne il tag admin.immortal: i danni di   ##
## Arena arrivano (numeri, statistiche), ma la vita     ##
## resta almeno a 1 (health/math/incoming_damage).      ##
## Non ferma /kill, il vuoto e le vittorie admin.       ##
## Tolto a fine partita (match/end/player)              ##
##########################################################

# Acceso: si spegne
execute if entity @s[tag=admin.immortal] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Immortale: spento.","color":"gray","bold":false}]
execute if entity @s[tag=admin.immortal] run return run tag @s remove admin.immortal

# Spento: si accende
tag @s add admin.immortal
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Immortale: acceso fino alla fine della partita.","color":"gray","bold":false}]
