##########################################################
## Chiamata da selection:dialog/pages/type_loop         ##
## Macro: selection:view loop (code, k, ID, id)         ##
## Pulsante dell'abilità skills[0] (codice base + k),   ##
## con spunta se è quella scelta                        ##
##########################################################

data modify storage selection:view button set value {label:[{text:""},{text:" "},{text:"",color:"white",bold:true}],tooltip:{text:"",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage selection:view button.label[0] set from storage selection:view skills[0].display.icon
data modify storage selection:view button.label[2].text set from storage selection:view skills[0].display.name
data modify storage selection:view button.tooltip.text set from storage selection:view skills[0].display.summary
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).meta{dynamicIndex:$(k)} run data modify storage selection:view button.label append value {text:" ✔",color:"green"}
$data modify storage selection:view button.action.command set value "/trigger selection.nav set $(code)"
data modify storage selection:view dialog.actions append from storage selection:view button
