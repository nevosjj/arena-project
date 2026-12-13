##########################################################
## Chiamata da arenaproject:recording/rounds/end        ##
## Esecutore: il giocatore ancora vivo                  ##
## Scrive il vincitore nel round e nell'evento          ##
## round_end (in 2v2 resterebbe l'ultimo dei vivi)      ##
##########################################################

function arenaproject:recording/timestamps/name
data modify storage arenaproject:match_recorder actual_match.rounds[-1].winner set from storage arenaproject:match_recorder name
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:match_recorder name
