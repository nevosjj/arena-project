###########################################################
## Chiamata da arenaproject:recording/dialog/pages/round ##
## Macro: arenaproject:recording_view args (r)           ##
###########################################################

$data modify storage arenaproject:recording_view round set from storage arenaproject:recording_view match.rounds[$(r)]
