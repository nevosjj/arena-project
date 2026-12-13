##########################################################
## Chiamata da arenaproject:selection/dialog/route/type ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:selection view.type (id, random) ##
## Pagina del tipo: un pulsante per abilità             ##
## (icona, nome, riassunto nel tooltip), Casuale        ##
## del tipo e Indietro verso l'Hub                      ##
##########################################################

function arenaproject:selection/dialog/base
data modify storage arenaproject:selection view.dialog.title set value [{text:""},{text:" "},{text:"",bold:true}]
data modify storage arenaproject:selection view.dialog.title[0] set from storage arenaproject:selection view.type.icon
data modify storage arenaproject:selection view.dialog.title[2].text set from storage arenaproject:selection view.type.name
data modify storage arenaproject:selection view.dialog.title[2].color set from storage arenaproject:selection view.type.color
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Scegli un'abilità per vederne i dettagli.",color:"gray"}}

# Pulsanti delle abilità (k = indice in ability_data)
$data modify storage arenaproject:selection view.skills set from storage arenaproject:ability_data/$(id) skills
data modify storage arenaproject:selection view.loop set value {k:0}
data modify storage arenaproject:selection view.loop.id set from storage arenaproject:selection view.type.id
data modify storage arenaproject:selection view.loop.ID set from storage arenaproject:selection view.type.ID
function arenaproject:selection/dialog/pages/type_loop

# Casuale del tipo
execute unless data storage arenaproject:selection types run function arenaproject:data/selection_types
data modify storage arenaproject:selection view.button set value {label:[{text:""},{text:" "},{text:"Casuale",color:"light_purple",bold:true}],tooltip:{text:"Sceglie a caso un'abilità di questo tipo",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage arenaproject:selection view.button.label[0] set from storage arenaproject:selection types.random_icon
$data modify storage arenaproject:selection view.button.action.command set value "/trigger ap.selection.nav set $(random)"
data modify storage arenaproject:selection view.dialog.actions append from storage arenaproject:selection view.button

# Indietro (anche con ESC)
data modify storage arenaproject:selection view.dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set 1"}}
function arenaproject:selection/dialog/show with storage arenaproject:selection view
