##################################################################
## Chiamata da arenaproject:selection/dialog/pages/ability_text ##
## Macro: arenaproject:selection view.type                      ##
## (confirmCode, toggleCode, code)                              ##
##################################################################

$data modify storage arenaproject:selection view.dialog.actions append value {label:{text:"Conferma",color:"green",bold:true},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set $(confirmCode)"}}
$execute unless data storage arenaproject:selection view.details if data storage arenaproject:selection view.skill.details run data modify storage arenaproject:selection view.dialog.actions append value {label:{text:"Dettagli",color:"yellow"},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set $(toggleCode)"}}
$execute if data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.dialog.actions append value {label:{text:"Descrizione",color:"yellow"},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set $(toggleCode)"}}

# Indietro (anche con ESC)
$data modify storage arenaproject:selection view.dialog.exit_action set value {label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set $(code)"}}
