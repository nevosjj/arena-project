##############################################################
## Chiamata da arenaproject:match/events/powerup/logic/pick ##
## Esecutore: il giocatore                                  ##
## Macro: i data del marker (type)                          ##
## Evento: {event:"powerup_pick",player,powerup}            ##
##############################################################

$data modify storage arenaproject:match_recorder event set value {event:"powerup_pick",powerup:"$(type)"}
function arenaproject:recording/timestamps/name
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:match_recorder name
function arenaproject:recording/timestamps/add
