#############################################################################
## Chiamata da arenaproject:recording/dialog/pages/timeline e da sé stessa ##
## Esecutore: il giocatore                                                 ##
## Pulsante del round loop.list[0]                                         ##
#############################################################################

data modify storage arenaproject:recording_view loop.entry set from storage arenaproject:recording_view loop.list[0]
function arenaproject:recording/dialog/text/number with storage arenaproject:recording_view loop.entry
function arenaproject:recording/dialog/text/time with storage arenaproject:recording_view loop.entry.duration

data modify storage arenaproject:recording_view button set value {label:[{text:"Round ",color:"yellow"},{text:"",color:"yellow"}],tooltip:[{text:"Durata: ",color:"gray"},{text:"",color:"white"},{text:"\nVincitore: ",color:"gray"},{text:"",color:"gold"}],width:200,action:{type:"minecraft:run_command",command:""}}
data modify storage arenaproject:recording_view button.label[1].text set from storage arenaproject:recording_view str
data modify storage arenaproject:recording_view button.tooltip[1].text set from storage arenaproject:recording_view time
data modify storage arenaproject:recording_view button.tooltip[3].text set from storage arenaproject:recording_view loop.entry.winner
function arenaproject:recording/dialog/button

data remove storage arenaproject:recording_view loop.list[0]
data modify storage arenaproject:recording_view loop.k set compute default integer arenaproject:recording/dialog/loop/next_k
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/timeline_loop
