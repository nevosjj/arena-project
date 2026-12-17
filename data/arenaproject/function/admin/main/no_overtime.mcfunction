#########################################################
## Chiamata da comando admin                           ##
## /function arenaproject:admin/main/no_overtime       ##
## Toglie l'overtime per il resto della partita:       ##
## se è già attivo (o sta per scattare) lo ferma, e da ##
## lì non riparte più (arenaproject:game_memory        ##
## adminOff.overtime, letto da                         ##
## arenaproject:match/round/end_selection)             ##
#########################################################

# Controllo partita in corso
execute unless entity @a[tag=in_game] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Nessuna partita in corso.","color":"gray","bold":false}]
execute unless entity @a[tag=in_game] run return fail

data modify storage arenaproject:game_memory adminOff.overtime set value 1b

# Overtime in corso o in arrivo: fermato (orologio, anello, danno extra, riga della sidebar)
function arenaproject:match/overtime/stop

tellraw @a[tag=in_game] [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Overtime disattivato per questa partita.","color":"gray","bold":false}]
