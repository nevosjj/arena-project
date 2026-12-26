##########################################################
## Chiamata da arenaproject:recording/dialog/route      ##
## Esecutore: il giocatore (score ap.temp)              ##
## Round r = nevlobby.rec - 300: durata, vincitore      ##
## ed eventi in ordine, e il pulsante Danni e cure      ##
##########################################################

# Round
scoreboard players operation @s ap.temp = @s nevlobby.rec
scoreboard players remove @s ap.temp 300
execute store result storage arenaproject:recording_view args.r int 1.0 run scoreboard players get @s ap.temp
data remove storage arenaproject:recording_view round
function arenaproject:recording/dialog/pages/round_load with storage arenaproject:recording_view args
execute unless data storage arenaproject:recording_view round run return run function arenaproject:recording/dialog/pages/timeline

# Con danni e cure c'è anche il loro pulsante; le partite più vecchie non li hanno
execute unless data storage arenaproject:recording_view round.recap[0] run function arenaproject:recording/dialog/base/notice
execute unless data storage arenaproject:recording_view round.recap[0] run data modify storage arenaproject:recording_view dialog.action.action.command set value "/trigger nevlobby.rec set 13"
execute if data storage arenaproject:recording_view round.recap[0] run function arenaproject:recording/dialog/pages/round_menu
function arenaproject:recording/dialog/text/number with storage arenaproject:recording_view round
data modify storage arenaproject:recording_view dialog.title set value [{text:"ʀᴏᴜɴᴅ ",color:"gray"},{text:"",color:"gold",bold:true}]
data modify storage arenaproject:recording_view dialog.title[1].text set from storage arenaproject:recording_view str

# Durata e vincitore
function arenaproject:recording/dialog/text/time with storage arenaproject:recording_view round.duration
data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"Durata: ",color:"gray"},{text:"",color:"white"},{text:"\nVincitore: ",color:"gray"},{text:"",color:"gold"}]}
data modify storage arenaproject:recording_view dialog.body[-1].contents[2].text set from storage arenaproject:recording_view time
data modify storage arenaproject:recording_view dialog.body[-1].contents[4].text set from storage arenaproject:recording_view round.winner

# Eventi
data modify storage arenaproject:recording_view loop set value {k:1}
data modify storage arenaproject:recording_view loop.list set from storage arenaproject:recording_view round.events
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/round_loop
execute unless data storage arenaproject:recording_view round.events[0] run data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Nessun evento registrato.",color:"gray"}}

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
