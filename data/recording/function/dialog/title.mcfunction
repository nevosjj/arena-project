##########################################################
## Chiamata da arenaproject:lobby/recording_page        ##
## Macro: nevlobby:outbox record (name, id)             ##
## Titolo della partita nelle pagine: "nome #id"        ##
##########################################################

$data modify storage arenaproject:recording_view match.title set value "$(name) #$(id)"
