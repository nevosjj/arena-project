##########################################################
## Chiamata da arenaproject:lobby/start/pid             ##
## Esecutore: giocatore con il tag nevlobby.handoff     ##
## Macro: arenaproject:lobby temp (pid)                 ##
## in_game se il pid è nel pacchetto della lobby        ##
##########################################################

$execute if data storage nevlobby:outbox request.players[{pid:$(pid)}] run tag @s add in_game
