#################################################################
## Chiamata da arenaproject:selection/dialog/pages/type_loop   ##
## Macro: arenaproject:selection view.loop                     ##
## (code, k, ID, id)                                           ##
## Tasto trasparente dell'abilità skills[0] (codice base + k): ##
## icona e nome, riassunto al passaggio del mouse, spunta se è ##
## quella scelta. Sta nel corpo del dialog (testo cliccabile)  ##
#################################################################

data modify storage arenaproject:selection view.button set value {text:"",extra:[{text:""},{text:" "},{text:"",color:"white",bold:true}],click_event:{action:"run_command",command:""},hover_event:{action:"show_text",value:{text:"",color:"gray"}}}
data modify storage arenaproject:selection view.button.extra[0] set from storage arenaproject:selection view.skills[0].display.icon
data modify storage arenaproject:selection view.button.extra[2].text set from storage arenaproject:selection view.skills[0].display.name
data modify storage arenaproject:selection view.button.extra[2].color set from storage arenaproject:selection view.type.color
data modify storage arenaproject:selection view.button.hover_event.value.text set from storage arenaproject:selection view.skills[0].display.summary
$execute if data storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(id).meta{dynamicIndex:$(k)} run data modify storage arenaproject:selection view.button.extra append value {text:" ✔",color:"green"}
$data modify storage arenaproject:selection view.button.click_event.command set value "/trigger ap.selection.nav set $(code)"
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:""}}
data modify storage arenaproject:selection view.dialog.body[-1].contents set from storage arenaproject:selection view.button
