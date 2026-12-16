##########################################################
## Chiamata da comando admin                            ##
## /function arenaproject:melody/debug/rebirth          ##
## Esecutore: un giocatore fuori partita (es. in lobby) ##
## Fa partire la melodia della rinascita per            ##
## ascoltarla: mette ap.melody.rebirth a 0 e avvia il   ##
## ciclo di rebirth_tick, che la fa avanzare finché lo  ##
## score non viene tolto dalla melodia stessa           ##
##########################################################

# In partita la fa già avanzare melody/tick: andrebbe a velocità doppia
execute if entity @s[tag=in_game] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Prova la melodia fuori dalla partita.","color":"gray","bold":false}]
execute if entity @s[tag=in_game] run return fail

scoreboard players set @s ap.melody.rebirth 0
schedule function arenaproject:melody/debug/rebirth_tick 1t replace
