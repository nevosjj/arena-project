######################################################
## Chiamata da arenaproject:recording/timestamps/   ##
## winner_join                                      ##
## Macro: arenaproject:match_recorder join (before, ##
## name)                                            ##
######################################################

$data modify storage arenaproject:match_recorder name set value "$(before) & $(name)"
