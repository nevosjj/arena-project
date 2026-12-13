##################################################################
## Chiamata da comando admin                                    ##
## /function arenaproject:admin/main/cancel_match               ##
## Annulla la partita in corso (arenaproject:match/end/cancel): ##
## senza vincitore, senza registrarla, ritorno in               ##
## lobby                                                        ##
##################################################################

# Controllo partita in corso
execute unless entity @a[tag=in_game] run tellraw @s [{"text":"ADMIN","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Nessuna partita in corso.","color":"gray","bold":false}]
execute unless entity @a[tag=in_game] run return fail

# Feedback ai giocatori della partita (prima del cleanup, che toglie in_game)
tellraw @a[tag=in_game] [{"text":"> ","color":"gray","bold":true},{"text":"Partita annullata da un admin.","color":"red","bold":false}]

function arenaproject:match/end/cancel
