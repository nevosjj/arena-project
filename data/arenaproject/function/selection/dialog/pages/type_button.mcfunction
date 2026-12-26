###############################################################
## Chiamata da arenaproject:selection/dialog/pages/type_loop ##
## Macro: arenaproject:selection view.loop                   ##
## (code, k, ID, id)                                         ##
## Pulsante dell'abilità skills[0] (codice base + k):        ##
## icona e nome, riassunto nel tooltip, spunta se è          ##
## quella scelta                                             ##
###############################################################

data modify storage arenaproject:selection view.button set value {label:[{text:""},{text:""},{text:" "},{text:"",color:"white",bold:true}],tooltip:{text:"",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage arenaproject:selection view.button.label[1] set from storage arenaproject:selection view.skills[0].display.icon
data modify storage arenaproject:selection view.button.label[3].text set from storage arenaproject:selection view.skills[0].display.name
data modify storage arenaproject:selection view.button.label[3].color set from storage arenaproject:selection view.type.color
data modify storage arenaproject:selection view.button.tooltip.text set from storage arenaproject:selection view.skills[0].display.summary
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).meta{dynamicIndex:$(k)} run data modify storage arenaproject:selection view.button.label append value {text:" ✔",color:"green"}
$data modify storage arenaproject:selection view.button.action.command set value "/trigger ap.selection.nav set $(code)"
data modify storage arenaproject:selection view.dialog.actions append from storage arenaproject:selection view.button
