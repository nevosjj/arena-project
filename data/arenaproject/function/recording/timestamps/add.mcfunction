###################################################################
## Chiamata da arenaproject:recording/timestamps/* || rounds/end ##
## Aggiunge l'evento in arenaproject:match_recorder event agli   ##
## eventi del round in corso, con il tempo del round             ##
## (#match round.minutes/seconds, azzerati da                    ##
## arenaproject:recording/rounds/start)                          ##
###################################################################

# Senza un round registrato l'evento si scarta
execute unless data storage arenaproject:match_recorder actual_match.rounds[-1] run return run data remove storage arenaproject:match_recorder event

# Tempo dall'inizio del round
execute store result storage arenaproject:match_recorder event.m int 1.0 run scoreboard players get #match ap.round.minutes
execute store result storage arenaproject:match_recorder event.s int 1.0 run scoreboard players get #match ap.round.seconds

# Inserimento
data modify storage arenaproject:match_recorder actual_match.rounds[-1].events append from storage arenaproject:match_recorder event
data remove storage arenaproject:match_recorder event
