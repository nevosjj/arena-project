##########################################################
## Chiamata da arenaproject:selection/dialog/pages/hub  ##
## Pulsante Casuale dell'Hub (codice 6):                ##
## sceglie a caso i tipi che mancano                    ##
##########################################################

execute unless data storage arenaproject:selection types run function arenaproject:data/selection_types
data modify storage arenaproject:selection view.button set value {label:[{text:""},{text:" "},{text:"Casuale",color:"light_purple",bold:true}],tooltip:{text:"Sceglie a caso le abilità che mancano",color:"gray"},width:300,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set 6"}}
data modify storage arenaproject:selection view.button.label[0] set from storage arenaproject:selection types.random_icon
data modify storage arenaproject:selection view.dialog.actions append from storage arenaproject:selection view.button
