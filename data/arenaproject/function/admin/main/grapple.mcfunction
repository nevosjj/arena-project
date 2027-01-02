####################################################################
## Chiamata da arenaproject:cmd (dialog)                          ##
## /function arenaproject:admin/main/grapple                      ##
## Esecutore: l'admin, in partita                                 ##
## Accende o spegne il PROTOTIPO del Rampino (tag grapple.test):  ##
## il tasto dell'abilità di controllo lancia il gancio e poi ti   ##
## tira, senza ricarica. L'abilità scelta torna quando si spegne. ##
## Tolto a fine partita (match/end/player)                        ##
####################################################################

execute unless entity @s[tag=in_game] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Devi essere in partita.","color":"gray","bold":false}]

# Acceso: si spegne
execute if entity @s[tag=grapple.test] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Rampino di prova: spento.","color":"gray","bold":false}]
execute if entity @s[tag=grapple.test] run return run tag @s remove grapple.test

# Spento: si accende
tag @s add grapple.test
tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Rampino di prova: acceso. Usa il tasto del controllo per lanciare il gancio, e di nuovo per farti tirare.","color":"gray","bold":false}]
