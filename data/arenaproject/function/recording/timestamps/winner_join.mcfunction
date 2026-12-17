##########################################################
## Chiamata da arenaproject:recording/timestamps/winner ##
## Macro: arenaproject:match_recorder event (player =   ##
## vincitori già scritti)                               ##
## Aggiunge il nome nuovo (match_recorder name) dopo    ##
## quelli già scritti, con " & "                        ##
##########################################################

data modify storage arenaproject:match_recorder join.name set from storage arenaproject:match_recorder name
$data modify storage arenaproject:match_recorder join.before set value "$(player)"
function arenaproject:recording/timestamps/winner_concat with storage arenaproject:match_recorder join
data remove storage arenaproject:match_recorder join
