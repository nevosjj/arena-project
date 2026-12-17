###################################################################
## Chiamata da arenaproject:lobby/on_leave                       ##
## Una squadra è rimasta senza giocatori dopo la selezione: chi  ##
## resta vince a tavolino (round.winner a tutti, poi la          ##
## vittoria normale della squadra). Ferma prima quello che       ##
## arenaproject:match/end/win non ferma, poi la vittoria normale ##
## (risultato e record compresi)                                 ##
###################################################################

execute if data storage arenaproject:match_data {id:"1v1"} run tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"L'avversario è uscito: vittoria a tavolino.","color":"gray","bold":false}]
execute unless data storage arenaproject:match_data {id:"1v1"} run tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"gold","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"La squadra avversaria è uscita: vittoria a tavolino.","color":"gray","bold":false}]

# Manichini della morte (a fine animazione chiamerebbero check_life)
kill @e[type=mannequin,tag=death_mannequin]

# Chi resta vince anche se è morto in questo round (arenaproject:match/end/win premia round.winner)
tag @a[tag=in_game] remove round.loser
tag @a[tag=in_game] add round.winner

function arenaproject:match/end/win
