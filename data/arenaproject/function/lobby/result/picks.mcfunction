############################################################
## Chiamata da arenaproject:lobby/result/players          ##
## Macro: arenaproject:lobby temp.player (pid)            ##
## Scelte del giocatore per pickrate e winrate della      ##
## lobby: picks = meta.abilityName delle 4 abilità, dalla ##
## memoria della partita (c'è anche per chi è uscito).    ##
## Una scelta che manca non entra nella lista             ##
############################################################

data modify storage arenaproject:lobby temp.player.picks set value []
$data modify storage arenaproject:lobby temp.player.picks append from storage arenaproject:game_memory players[{pid:$(pid)}].skills.offensive.meta.abilityName
$data modify storage arenaproject:lobby temp.player.picks append from storage arenaproject:game_memory players[{pid:$(pid)}].skills.utility.meta.abilityName
$data modify storage arenaproject:lobby temp.player.picks append from storage arenaproject:game_memory players[{pid:$(pid)}].skills.support.meta.abilityName
$data modify storage arenaproject:lobby temp.player.picks append from storage arenaproject:game_memory players[{pid:$(pid)}].skills.ultimate.meta.abilityName
