############################################################
## Chiamata da arenaproject:recording/dialog/pages/player ##
## Macro: arenaproject:recording_view args (p)            ##
############################################################

$data modify storage arenaproject:recording_view player set from storage arenaproject:recording_view match.players[$(p)]
