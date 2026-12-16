##########################################################
## Chiamata da arenaproject:lobby/on_leave              ##
## Un giocatore è uscito durante la selezione (o non è  ##
## rimasto nessuno): partita annullata                  ##
##########################################################

tellraw @a[tag=in_game] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Annullata: un giocatore è uscito.","color":"gray","bold":false}]
function arenaproject:match/end/cancel
