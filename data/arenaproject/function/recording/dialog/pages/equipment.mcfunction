##########################################################
## Chiamata da arenaproject:recording/dialog/route      ##
## Esecutore: il giocatore                              ##
## Equipaggiamento: testa e 4 abilità di ogni giocatore ##
##########################################################

function arenaproject:recording/dialog/base/notice
data modify storage arenaproject:recording_view dialog.action.action.command set value "/trigger nevlobby.rec set 10"
data modify storage arenaproject:recording_view dialog.title set value [{text:"ʀᴇɢɪsᴛʀᴏ ",color:"gray"},{text:"ᴇǫᴜɪᴘᴀɢɢɪᴀᴍᴇɴᴛᴏ",color:"aqua",bold:true}]

data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"",color:"gold"}}
data modify storage arenaproject:recording_view dialog.body[-1].contents.text set from storage arenaproject:recording_view match.title

data modify storage arenaproject:recording_view loop set value {k:0}
data modify storage arenaproject:recording_view loop.list set from storage arenaproject:recording_view match.players
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/equipment_loop

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
