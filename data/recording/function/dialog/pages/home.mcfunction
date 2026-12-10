##########################################################
## Chiamata da recording:dialog/route || dialog/open    ##
## Esecutore: il giocatore                              ##
## Home: un pulsante per partita salvata, dalla         ##
## più recente (slot saveIndex - 1) all'indietro        ##
##########################################################

function recording:dialog/base/menu
data modify storage nevlobby:recording_view dialog.title set value [{text:"ʀᴇɢɪsᴛʀᴏ ",color:"gray"},{text:"ᴘᴀʀᴛɪᴛᴇ",color:"gold",bold:true}]
data modify storage nevlobby:recording_view dialog.exit_action set value {label:{text:"Chiudi",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger recording.nav set 9"}}

# Nessuna partita salvata
execute unless data storage nevlobby:records elements[].match_id run return run function recording:dialog/pages/home_empty

data modify storage nevlobby:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Le ultime partite giocate, dalla più recente.",color:"gray"}}

# Pulsanti (7 slot, i = slot, k = quanti ne ho visti)
data modify storage nevlobby:recording_view loop set value {k:0}
data modify storage nevlobby:recording_view loop.i set compute default integer recording:dialog/home/first
function recording:dialog/pages/home_loop with storage nevlobby:recording_view loop

function recording:dialog/show with storage nevlobby:recording_view
