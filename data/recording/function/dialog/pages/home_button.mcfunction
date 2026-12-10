##########################################################
## Chiamata da recording:dialog/pages/home_loop         ##
## Esecutore: il giocatore                              ##
## Macro: nevlobby:recording_view loop (i)              ##
## Pulsante della partita nello slot i (codice 100+i)   ##
##########################################################

$data modify storage nevlobby:recording_view match set from storage nevlobby:records elements[$(i)]
function recording:dialog/text/time with storage nevlobby:recording_view match.duration

data modify storage nevlobby:recording_view button set value {label:{text:"",color:"gold"},tooltip:[{text:"Mappa: ",color:"gray"},{text:"",color:"white"},{text:"\nModalità: ",color:"gray"},{text:"",color:"white"},{text:"\nDurata: ",color:"gray"},{text:"",color:"white"},{text:"\nVincitore: ",color:"gray"},{text:"",color:"gold"}],width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage nevlobby:recording_view button.label.text set from storage nevlobby:recording_view match.match_id
data modify storage nevlobby:recording_view button.tooltip[1].text set from storage nevlobby:recording_view match.map
data modify storage nevlobby:recording_view button.tooltip[3].text set from storage nevlobby:recording_view match.type
data modify storage nevlobby:recording_view button.tooltip[5].text set from storage nevlobby:recording_view time
data modify storage nevlobby:recording_view button.tooltip[7].text set from storage nevlobby:recording_view match.players[{winner:1b}].username
$data modify storage nevlobby:recording_view button.action.command set value "/trigger recording.nav set 10$(i)"

data modify storage nevlobby:recording_view dialog.actions append from storage nevlobby:recording_view button
