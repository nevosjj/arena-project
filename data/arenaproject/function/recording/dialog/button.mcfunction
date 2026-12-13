##############################################################
## Chiamata da arenaproject:recording/dialog/pages/*_loop   ##
## Aggiunge arenaproject:recording_view button ai pulsanti, ##
## con il codice loop.base + loop.k                         ##
##############################################################

data modify storage arenaproject:recording_view loop.code set compute default integer arenaproject:recording/dialog/loop/code
function arenaproject:recording/dialog/button_command with storage arenaproject:recording_view loop
data modify storage arenaproject:recording_view dialog.actions append from storage arenaproject:recording_view button
