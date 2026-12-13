#####################################################################
## Chiamata da arenaproject:recording/dialog/route || pages/player ##
## Esecutore: il giocatore                                         ##
## Statistiche: un pulsante per giocatore (200+p)                  ##
#####################################################################

function arenaproject:recording/dialog/base/menu
data modify storage arenaproject:recording_view dialog.title set value [{text:"ʀᴇɢɪsᴛʀᴏ ",color:"gray"},{text:"sᴛᴀᴛɪsᴛɪᴄʜᴇ",color:"red",bold:true}]
data modify storage arenaproject:recording_view dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger nevlobby.rec set 10"}}

data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"",color:"gold"},{text:"\nScegli un giocatore.",color:"gray"}]}
data modify storage arenaproject:recording_view dialog.body[-1].contents[1].text set from storage arenaproject:recording_view match.title

data modify storage arenaproject:recording_view loop set value {k:0,base:200}
data modify storage arenaproject:recording_view loop.list set from storage arenaproject:recording_view match.players
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/stats_loop

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
