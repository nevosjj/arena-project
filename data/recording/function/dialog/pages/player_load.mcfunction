##########################################################
## Chiamata da recording:dialog/pages/player            ##
## Macro: nevlobby:recording_view args (p)              ##
##########################################################

$data modify storage nevlobby:recording_view player set from storage nevlobby:recording_view match.players[$(p)]
