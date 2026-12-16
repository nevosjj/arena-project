##################################################################
## Chiamata da comando admin                                    ##
## /function arenaproject:admin/main/cancel_match               ##
## Annulla la partita in corso (arenaproject:match/end/cancel): ##
## senza vincitore, senza registrarla, ritorno in               ##
## lobby                                                        ##
##################################################################

# Controllo partita in corso
execute unless entity @a[tag=in_game] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Nessuna partita in corso.","color":"gray","bold":false}]
execute unless entity @a[tag=in_game] run return fail

# Feedback ai giocatori della partita (prima del cleanup, che toglie in_game)
tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Annullata da un admin.","color":"gray","bold":false}]

function arenaproject:match/end/cancel
