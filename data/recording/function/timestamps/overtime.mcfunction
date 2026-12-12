##########################################################
## Chiamata da match:events/overtime                    ##
## Evento: {event:"overtime"}                           ##
##########################################################

data modify storage arenaproject:match_recorder event set value {event:"overtime"}
function recording:timestamps/add
