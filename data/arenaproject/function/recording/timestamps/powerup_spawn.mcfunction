################################################################
## Chiamata da arenaproject:match/events/powerup/logic/appear ##
## Esecutore: il marker del potenziamento                     ##
## Macro: i data del marker (type)                            ##
## Evento: {event:"powerup_spawn",powerup}                    ##
################################################################

$data modify storage arenaproject:match_recorder event set value {event:"powerup_spawn",powerup:"$(type)"}
function arenaproject:recording/timestamps/add
