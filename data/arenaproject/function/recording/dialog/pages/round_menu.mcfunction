############################################################
## Chiamata da arenaproject:recording/dialog/pages/round  ##
## Esecutore: il giocatore (score ap.temp = r)            ##
## Dialog con il pulsante Danni e cure (400+r) e Indietro ##
############################################################

function arenaproject:recording/dialog/base/menu
data modify storage arenaproject:recording_view dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger nevlobby.rec set 13"}}

data modify storage arenaproject:recording_view button set value {label:{text:"Danni e cure",color:"red"},tooltip:{text:"Danni subiti e cure ricevute da ogni giocatore in questo round"},width:200,action:{type:"minecraft:run_command",command:""}}
scoreboard players add @s ap.temp 400
execute store result storage arenaproject:recording_view args.code int 1 run scoreboard players get @s ap.temp
function arenaproject:recording/dialog/button_command with storage arenaproject:recording_view args
data modify storage arenaproject:recording_view dialog.actions append from storage arenaproject:recording_view button
