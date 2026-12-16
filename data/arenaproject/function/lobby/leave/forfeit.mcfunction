###################################################################
## Chiamata da arenaproject:lobby/on_leave                       ##
## Un giocatore è uscito dopo la selezione: chi resta            ##
## vince a tavolino (1v1). Ferma prima quello che                ##
## arenaproject:match/end/win non ferma, poi la vittoria normale ##
## (risultato e record compresi)                                 ##
###################################################################

tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"L'avversario è uscito: vittoria a tavolino.","color":"gray","bold":false}]

# Manichini della morte (a fine animazione chiamerebbero check_life)
kill @e[type=mannequin,tag=death_mannequin]

# Chi resta vince anche se è morto in questo round (win premia chi non ha death)
scoreboard players reset @a[tag=in_game] ap.death

function arenaproject:match/end/win
