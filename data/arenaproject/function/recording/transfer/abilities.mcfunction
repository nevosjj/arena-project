##########################################################
## Chiamata da arenaproject:recording/transfer/player   ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:match_recorder player (ID)       ##
## Copia il nome delle 4 abilità scelte nel suo record  ##
##########################################################

$data modify storage arenaproject:match_recorder player.skills.offensive set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.offensive.display.name
$data modify storage arenaproject:match_recorder player.skills.utility set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.utility.display.name
$data modify storage arenaproject:match_recorder player.skills.support set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.support.display.name
$data modify storage arenaproject:match_recorder player.skills.ultimate set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.ultimate.display.name
