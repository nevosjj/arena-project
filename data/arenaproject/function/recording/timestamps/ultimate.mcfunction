##############################################################
## Chiamata da arenaproject:skills/activations/flow/generic ##
## Esecutore: il giocatore                                  ##
## Macro: arenaproject:game_memory temporary.activation     ##
##        (ID, playerName)                                  ##
## Evento: {event:"ultimate",player,skill}                  ##
##############################################################

data modify storage arenaproject:match_recorder event set value {event:"ultimate"}
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:game_memory temporary.activation.playerName
$data modify storage arenaproject:match_recorder event.skill set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.ultimate.display.name
function arenaproject:recording/timestamps/add
