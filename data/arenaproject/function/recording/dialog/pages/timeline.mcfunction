####################################################################
## Chiamata da arenaproject:recording/dialog/route || pages/round ##
## Esecutore: il giocatore                                        ##
## Timeline: durata media e un pulsante per round                 ##
## (300+r)                                                        ##
####################################################################

function arenaproject:recording/dialog/base/menu
data modify storage arenaproject:recording_view dialog.title set value [{text:"ʀᴇɢɪsᴛʀᴏ ",color:"gray"},{text:"ᴛɪᴍᴇʟɪɴᴇ",color:"yellow",bold:true}]
data modify storage arenaproject:recording_view dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger nevlobby.rec set 10"}}

function arenaproject:recording/dialog/text/time with storage arenaproject:recording_view match.avg_round
data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"",color:"gold"},{text:"\nDurata media dei round: ",color:"gray"},{text:"",color:"white"}]}
data modify storage arenaproject:recording_view dialog.body[-1].contents[1].text set from storage arenaproject:recording_view match.title
data modify storage arenaproject:recording_view dialog.body[-1].contents[3].text set from storage arenaproject:recording_view time

# Nessun round: il dialog diventa un notice con il solo Indietro
execute unless data storage arenaproject:recording_view match.rounds[0] run return run function arenaproject:recording/dialog/pages/timeline_empty

data modify storage arenaproject:recording_view loop set value {k:0,base:300}
data modify storage arenaproject:recording_view loop.list set from storage arenaproject:recording_view match.rounds
function arenaproject:recording/dialog/pages/timeline_loop

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
