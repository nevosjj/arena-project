##########################################################
## Chiamata da arenaproject:recording/rounds/end        ##
## Esecutore: un giocatore della squadra vincente       ##
## (round.winner)                                       ##
## Scrive il vincitore nel round e nell'evento          ##
## round_end. Più vincitori (2v2): nomi uniti con " & " ##
## (arenaproject:recording/timestamps/winner_join)      ##
##########################################################

function arenaproject:recording/timestamps/name
execute if data storage arenaproject:match_recorder event.player run function arenaproject:recording/timestamps/winner_join with storage arenaproject:match_recorder event
data modify storage arenaproject:match_recorder actual_match.rounds[-1].winner set from storage arenaproject:match_recorder name
data modify storage arenaproject:match_recorder event.player set from storage arenaproject:match_recorder name
