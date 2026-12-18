#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/rebirth ##
## Esecutore: il giocatore rinato                                    ##
## Evento: {event:"rebirth",player}. L'uccisione prima della         ##
## rinascita è già registrata (recording/timestamps/kill)            ##
#######################################################################

data modify storage arenaproject:match_recorder event set value {event:"rebirth"}
function arenaproject:recording/timestamps/name
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:match_recorder name
function arenaproject:recording/timestamps/add
data remove storage arenaproject:match_recorder name
