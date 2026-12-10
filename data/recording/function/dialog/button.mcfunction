##########################################################
## Chiamata da recording:dialog/pages/*_loop            ##
## Aggiunge nevlobby:recording_view button ai pulsanti, ##
## con il codice loop.base + loop.k                     ##
##########################################################

data modify storage nevlobby:recording_view loop.code set compute default integer recording:dialog/loop/code
function recording:dialog/button_command with storage nevlobby:recording_view loop
data modify storage nevlobby:recording_view dialog.actions append from storage nevlobby:recording_view button
