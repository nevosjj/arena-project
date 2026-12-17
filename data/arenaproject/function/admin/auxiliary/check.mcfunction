################################################################
## Chiamata da arenaproject:admin/main/round_win || match_win ##
## Controlla che il round sia in combattimento,               ##
## e che l'esecutore sia un giocatore vivo in game.           ##
## L'avversario non serve: senza avversari vivi la vittoria   ##
## si assegna direttamente (admin/auxiliary/force_*)          ##
## Ritorna 1 se si può procedere, fail altrimenti             ##
################################################################

# Esecutore valido
execute unless entity @s[type=player,tag=in_game,tag=!round.dead] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Devi essere un giocatore vivo in partita.","color":"gray","bold":false}]
execute unless entity @s[type=player,tag=in_game,tag=!round.dead] run return fail

# Combattimento iniziato (non in selezione o apertura cancelli)
execute unless entity @s[tag=energy.activated] run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il combattimento non è ancora iniziato.","color":"gray","bold":false}]
execute unless entity @s[tag=energy.activated] run return fail

# Round già concluso
execute if data storage arenaproject:game_memory round{ended:1b} run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Il round è già concluso.","color":"gray","bold":false}]
execute if data storage arenaproject:game_memory round{ended:1b} run return fail

return 1
