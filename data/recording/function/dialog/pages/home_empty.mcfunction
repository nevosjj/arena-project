##########################################################
## Chiamata da recording:dialog/pages/home              ##
## Esecutore: il giocatore                              ##
## Nessuna partita salvata                              ##
##########################################################

function recording:dialog/base/notice
data modify storage nevlobby:recording_view dialog.title set value [{text:"ʀᴇɢɪsᴛʀᴏ ",color:"gray"},{text:"ᴘᴀʀᴛɪᴛᴇ",color:"gold",bold:true}]
data modify storage nevlobby:recording_view dialog.action set value {label:{text:"Chiudi",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger recording.nav set 9"}}
data modify storage nevlobby:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Non c'è ancora nessuna partita registrata.",color:"gray"}}
function recording:dialog/show with storage nevlobby:recording_view
