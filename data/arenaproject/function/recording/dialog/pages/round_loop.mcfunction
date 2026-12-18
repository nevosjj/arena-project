##########################################################################
## Chiamata da arenaproject:recording/dialog/pages/round e da sé stessa ##
## Esecutore: il giocatore                                              ##
## Evento loop.list[0]: item (icon) e accanto                           ##
## "Evento k / Tempo m:ss / descrizione"                                ##
## (arenaproject:recording/dialog/events/*)                             ##
##########################################################################

data modify storage arenaproject:recording_view loop.entry set from storage arenaproject:recording_view loop.list[0]
data modify storage arenaproject:recording_view icon set value "minecraft:paper"

# Numero e tempo
data modify storage arenaproject:recording_view args.n set from storage arenaproject:recording_view loop.k
function arenaproject:recording/dialog/text/number with storage arenaproject:recording_view args
function arenaproject:recording/dialog/text/time with storage arenaproject:recording_view loop.entry
data modify storage arenaproject:recording_view line set value [{text:""},{text:"Evento ",color:"gold",bold:true},{text:"",color:"gold",bold:true},{text:"\nTempo ",color:"gray"},{text:"",color:"white"},{text:"\n"}]
data modify storage arenaproject:recording_view line[2].text set from storage arenaproject:recording_view str
data modify storage arenaproject:recording_view line[4].text set from storage arenaproject:recording_view time

# Descrizione
execute if data storage arenaproject:recording_view loop.entry{event:"ultimate"} run function arenaproject:recording/dialog/events/ultimate
execute if data storage arenaproject:recording_view loop.entry{event:"powerup_spawn"} run function arenaproject:recording/dialog/events/powerup_spawn
execute if data storage arenaproject:recording_view loop.entry{event:"powerup_pick"} run function arenaproject:recording/dialog/events/powerup_pick
execute if data storage arenaproject:recording_view loop.entry{event:"kill"} run function arenaproject:recording/dialog/events/kill
execute if data storage arenaproject:recording_view loop.entry{event:"rebirth"} run function arenaproject:recording/dialog/events/rebirth
execute if data storage arenaproject:recording_view loop.entry{event:"overtime"} run function arenaproject:recording/dialog/events/overtime
execute if data storage arenaproject:recording_view loop.entry{event:"round_end"} run function arenaproject:recording/dialog/events/round_end

data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:item",item:{id:"minecraft:paper",count:1},show_decorations:false,show_tooltip:false,width:16,height:16,description:{width:250,contents:[]}}
data modify storage arenaproject:recording_view dialog.body[-1].item.id set from storage arenaproject:recording_view icon
data modify storage arenaproject:recording_view dialog.body[-1].description.contents set from storage arenaproject:recording_view line

data remove storage arenaproject:recording_view loop.list[0]
data modify storage arenaproject:recording_view loop.k set compute default integer arenaproject:recording/dialog/loop/next_k
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/round_loop
