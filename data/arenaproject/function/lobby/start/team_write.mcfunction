####################################################
## Chiamata da arenaproject:lobby/start/team_save ##
## Macro: arenaproject:lobby temp (pid, team)     ##
####################################################

$data modify storage nevlobby:outbox request.players[{pid:$(pid)}].team set value $(team)
