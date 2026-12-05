##########################################################
## Chiamata da selection:dialog/pages/hub               ##
## Macro: selection:view type (id, ID, code)            ##
## Pulsante del tipo: icona, nome del tipo e abilità    ##
## scelta ("—" se manca); porta alla pagina del tipo    ##
##########################################################

data modify storage selection:view button set value {label:[{text:""},{text:" "},{text:"",bold:true},{text:"  "},{text:"—",color:"dark_gray"}],tooltip:{text:"Nessuna abilità scelta",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage selection:view button.label[0] set from storage selection:view type.icon
data modify storage selection:view button.label[2].text set from storage selection:view type.name
data modify storage selection:view button.label[2].color set from storage selection:view type.color

# Abilità già scelta
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).display.name run function selection:dialog/pages/hub_pick with storage selection:view type

$data modify storage selection:view button.action.command set value "/trigger selection.nav set $(code)"
data modify storage selection:view dialog.actions append from storage selection:view button
