############################################################
## Chiamata da arenaproject:lobby/start                   ##
## Macro: text (il motivo)                                ##
## Annulla la partita prima che cominci. Chiude l'arena   ##
## (close: mappa e dati di setup), toglie i tag in_game e ##
## nevlobby.handoff e il pacchetto                        ##
############################################################

$tellraw @a[tag=nevlobby.handoff] [{"text":"ᴘᴀʀᴛɪᴛᴀ","color":"red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Annullata: $(text).","color":"gray","bold":false}]

# Mappa e dati di setup
function arenaproject:lobby/close

# Tag e pacchetto
tag @a[tag=nevlobby.handoff] remove in_game
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return fail
