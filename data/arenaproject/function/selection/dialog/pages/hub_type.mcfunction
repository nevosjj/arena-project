##########################################################
## Chiamata da arenaproject:selection/dialog/pages/hub  ##
## Macro: arenaproject:selection view.type              ##
## (id, ID, code)                                       ##
## Pulsante del tipo: nome del tipo e abilità           ##
## scelta ("—" se manca); porta alla pagina del tipo    ##
##########################################################

data modify storage arenaproject:selection view.button set value {label:[{text:""},{text:"",bold:true},{text:"  "},{text:"—",color:"dark_gray"}],tooltip:{text:"Nessuna abilità scelta",color:"gray"},width:300,action:{type:"minecraft:run_command",command:""}}
data modify storage arenaproject:selection view.button.label[1].text set from storage arenaproject:selection view.type.name
data modify storage arenaproject:selection view.button.label[1].color set from storage arenaproject:selection view.type.color

# Abilità già scelta
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).display.name run function arenaproject:selection/dialog/pages/hub_pick with storage arenaproject:selection view.type

$data modify storage arenaproject:selection view.button.action.command set value "/trigger ap.selection.nav set $(code)"
data modify storage arenaproject:selection view.dialog.actions append from storage arenaproject:selection view.button
