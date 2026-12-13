##########################################################
## Chiamata da arenaproject:match/events/end_selection  ##
## Apertura cancelli: inizia un nuovo round             ##
## Azzera l'orologio del round e crea il suo elemento   ##
## in actual_match.rounds                               ##
##########################################################

# Orologio del round (aumentato da arenaproject:match/display/time/check)
scoreboard players set #match ap.round.minutes 0
scoreboard players set #match ap.round.seconds 0

# Numero del round
data modify storage arenaproject:match_recorder actual_match.round_count set compute default integer arenaproject:recording/round/next_count

# Nuovo elemento
data modify storage arenaproject:match_recorder actual_match.rounds append value {n:0,duration:{m:0,s:0},winner:"",events:[]}
data modify storage arenaproject:match_recorder actual_match.rounds[-1].n set from storage arenaproject:match_recorder actual_match.round_count
