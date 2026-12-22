###########################################################
## Chiamata da arenaproject:lobby/start/prefs            ##
## Macro: arenaproject:lobby temp (pid)                  ##
## Impostazioni del giocatore in temp.prefs, posto nella ##
## classifica della lobby in temp.rank (se c'è),         ##
## cosmetici in temp.cosmetics (se ne ha)                ##
###########################################################

$data modify storage arenaproject:lobby temp.prefs set from storage nevlobby:outbox request.players[{pid:$(pid)}].prefs
$data modify storage arenaproject:lobby temp.rank set from storage nevlobby:outbox request.players[{pid:$(pid)}].rank
$data modify storage arenaproject:lobby temp.cosmetics set from storage nevlobby:outbox request.players[{pid:$(pid)}].cosmetics
