##########################################################
## Chiamata da arenaproject:match/events/overtime       ##
## Evento: {event:"overtime"}                           ##
##########################################################

data modify storage arenaproject:match_recorder event set value {event:"overtime"}
function arenaproject:recording/timestamps/add
