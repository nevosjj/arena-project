#######################################################################
## Chiamata da arenaproject:skills/list/support/vampiric_chain/trail ##
## Posizione: da dove parte la scia                                  ##
## Macro: i data del marker (x, y, z, color, duration, count)        ##
#######################################################################

# Colore catena: #630f17 -> 6491927
$particle trail{target:[$(x),$(y),$(z)],color:$(color),duration:$(duration)} ~ ~1 ~ 0.2 0.2 0.2 0 $(count) force