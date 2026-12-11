##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## I giocatori non tornano col pacchetto: annulla la    ##
## partita prima che cominci. Toglie i dati di setup,   ##
## i tag in_game e nevlobby.handoff, il pacchetto.      ##
## La mappa resta piazzata (la sovrascrive la prossima) ##
##########################################################

tellraw @a[tag=nevlobby.handoff] [{"text":"\n> ","color":"gray","bold":true},{"text":"Partita annullata: giocatori non validi.","color":"red","bold":false}]

# Dati di setup
data remove storage match_recorder:data actual_match
data remove storage map_data:1v1 temporary
data remove storage map_data:1v1 list
data remove storage match_data:1v1 list
data remove storage ability_data:offensive skills
data remove storage ability_data:support skills
data remove storage ability_data:utility skills
data remove storage ability_data:ultimate skills

# Tag e pacchetto
tag @a[tag=nevlobby.handoff] remove in_game
tag @a remove nevlobby.handoff
data remove storage nevlobby:outbox request
return fail
