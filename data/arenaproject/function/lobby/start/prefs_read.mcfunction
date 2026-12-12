##########################################################
## Chiamata da arenaproject:lobby/start/prefs           ##
## Macro: arenaproject:lobby temp (pid)                 ##
## Impostazioni del giocatore in temp.prefs             ##
##########################################################

$data modify storage arenaproject:lobby temp.prefs set from storage nevlobby:outbox request.players[{pid:$(pid)}].prefs
