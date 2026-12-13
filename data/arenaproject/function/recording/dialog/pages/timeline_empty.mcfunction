##############################################################
## Chiamata da arenaproject:recording/dialog/pages/timeline ##
## Esecutore: il giocatore                                  ##
## Partita senza round registrati                           ##
##############################################################

data modify storage arenaproject:recording_view dialog.type set value "minecraft:notice"
data modify storage arenaproject:recording_view dialog.action set from storage arenaproject:recording_view dialog.exit_action
data remove storage arenaproject:recording_view dialog.exit_action
data remove storage arenaproject:recording_view dialog.actions
data remove storage arenaproject:recording_view dialog.columns
data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Nessun round registrato.",color:"gray"}}
function arenaproject:recording/dialog/show with storage arenaproject:recording_view
