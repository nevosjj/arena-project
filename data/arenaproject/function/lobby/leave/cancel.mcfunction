##########################################################
## Chiamata da arenaproject:lobby/on_leave              ##
## Un giocatore è uscito durante la selezione (o non è  ##
## rimasto nessuno): partita annullata                  ##
##########################################################

tellraw @a[tag=in_game] [{"text":"\n> ","color":"gray","bold":true},{"text":"Partita annullata: un giocatore è uscito.","color":"red","bold":false}]
function arenaproject:match/end/cancel
