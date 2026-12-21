########################################################
## Chiamata da arenaproject:lobby/start/prefs         ##
## Macro: arenaproject:lobby temp (pid)               ##
## Impostazioni del giocatore in temp.prefs e posto   ##
## nella classifica della lobby in temp.rank (se c'è) ##
########################################################

$data modify storage arenaproject:lobby temp.prefs set from storage nevlobby:outbox request.players[{pid:$(pid)}].prefs
$data modify storage arenaproject:lobby temp.rank set from storage nevlobby:outbox request.players[{pid:$(pid)}].rank
