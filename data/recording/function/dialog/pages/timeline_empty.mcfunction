##########################################################
## Chiamata da recording:dialog/pages/timeline          ##
## Esecutore: il giocatore                              ##
## Partita senza round registrati                       ##
##########################################################

data modify storage nevlobby:recording_view dialog.type set value "minecraft:notice"
data modify storage nevlobby:recording_view dialog.action set from storage nevlobby:recording_view dialog.exit_action
data remove storage nevlobby:recording_view dialog.exit_action
data remove storage nevlobby:recording_view dialog.actions
data remove storage nevlobby:recording_view dialog.columns
data modify storage nevlobby:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Nessun round registrato.",color:"gray"}}
function recording:dialog/show with storage nevlobby:recording_view
