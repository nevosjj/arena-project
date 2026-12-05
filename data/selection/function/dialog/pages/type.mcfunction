##########################################################
## Chiamata da selection:dialog/route/type              ##
## Esecutore: il giocatore                              ##
## Macro: selection:view type (id, random)              ##
## Pagina del tipo: un pulsante per abilità             ##
## (icona, nome, riassunto nel tooltip), Casuale        ##
## del tipo e Indietro verso l'Hub                      ##
##########################################################

function selection:dialog/base
data modify storage selection:view dialog.title set value [{text:""},{text:" "},{text:"",bold:true}]
data modify storage selection:view dialog.title[0] set from storage selection:view type.icon
data modify storage selection:view dialog.title[2].text set from storage selection:view type.name
data modify storage selection:view dialog.title[2].color set from storage selection:view type.color
data modify storage selection:view dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Scegli un'abilità per vederne i dettagli.",color:"gray"}}

# Pulsanti delle abilità (k = indice in ability_data)
$data modify storage selection:view skills set from storage ability_data:$(id) skills
data modify storage selection:view loop set value {k:0}
data modify storage selection:view loop.id set from storage selection:view type.id
data modify storage selection:view loop.ID set from storage selection:view type.ID
function selection:dialog/pages/type_loop

# Casuale del tipo
data modify storage selection:view button set value {label:[{text:""},{text:" "},{text:"Casuale",color:"light_purple",bold:true}],tooltip:{text:"Sceglie a caso un'abilità di questo tipo",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage selection:view button.label[0] set from storage selection:types random_icon
$data modify storage selection:view button.action.command set value "/trigger selection.nav set $(random)"
data modify storage selection:view dialog.actions append from storage selection:view button

# Indietro (anche con ESC)
data modify storage selection:view dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger selection.nav set 1"}}
function selection:dialog/show with storage selection:view
