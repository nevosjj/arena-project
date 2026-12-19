##########################################################################
## Chiamata da arenaproject:recording/dialog/pages/stats e da sé stessa ##
## Pulsante del giocatore loop.list[0]: testa                           ##
## (componente object player), nome e icona di chi ha vinto             ##
##########################################################################

data modify storage arenaproject:recording_view loop.entry set from storage arenaproject:recording_view loop.list[0]

data modify storage arenaproject:recording_view button set value {label:[{text:""},{type:"object",object:"player",player:{name:""}},{text:" "},{text:"",color:"white"}],tooltip:{text:"Statistiche del giocatore"},width:200,action:{type:"minecraft:run_command",command:""}}
data modify storage arenaproject:recording_view button.label[1].player.name set from storage arenaproject:recording_view loop.entry.username
data modify storage arenaproject:recording_view button.label[3].text set from storage arenaproject:recording_view loop.entry.username
execute if data storage arenaproject:recording_view loop.entry{winner:1b} run data modify storage arenaproject:recording_view button.label append value {text:" ",extra:[{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"player_list/remove_operator"}]}
function arenaproject:recording/dialog/button

data remove storage arenaproject:recording_view loop.list[0]
data modify storage arenaproject:recording_view loop.k set compute default integer arenaproject:recording/dialog/loop/next_k
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/stats_loop
