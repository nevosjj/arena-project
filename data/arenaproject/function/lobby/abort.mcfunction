##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## I giocatori non tornano col pacchetto: annulla la    ##
## partita prima che cominci. Chiude l'arena (close:    ##
## mappa e dati di setup), toglie i tag in_game e       ##
## nevlobby.handoff e il pacchetto                      ##
##########################################################

tellraw @a[tag=nevlobby.handoff] [{"text":"\n> ","color":"gray","bold":true},{"text":"Partita annullata: giocatori non validi.","color":"red","bold":false}]

# Mappa e dati di setup
function arenaproject:lobby/close

# Tag e pacchetto
tag @a[tag=nevlobby.handoff] remove in_game
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return fail
