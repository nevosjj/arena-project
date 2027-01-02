#############################################################
## Chiamata da arenaproject:selection/dialog/route/ability ##
## Esecutore: il giocatore                                 ##
## Macro: arenaproject:selection view.type (id, index)     ##
## Dettaglio dell'abilità (confirmation): icona e          ##
## riassunto, cosa fa, statistiche, Conferma/Indietro      ##
#############################################################

# Abilità inesistente (codice scritto a mano o storage cambiato)
$execute unless data storage arenaproject:ability_data/$(id) skills[$(index)] run return run function arenaproject:selection/dialog/release
$data modify storage arenaproject:selection view.skill set from storage arenaproject:ability_data/$(id) skills[$(index)].display

# Testi nuovi (bozza, solo alcune abilità): descrizione unica con i numeri dentro
execute if data storage arenaproject:selection view.skill.text run return run function arenaproject:selection/dialog/pages/ability_text

data modify storage arenaproject:selection view.dialog set value {type:"minecraft:confirmation",title:[{text:""},{text:" "},{text:"",bold:true}],body:[],pause:false,after_action:"wait_for_response",can_close_with_escape:true,\
    yes:{label:{text:"Conferma",color:"green",bold:true},width:150,action:{type:"minecraft:run_command",command:""}},\
    no:{label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:run_command",command:""}}}
data modify storage arenaproject:selection view.dialog.title[0] set from storage arenaproject:selection view.skill.icon
data modify storage arenaproject:selection view.dialog.title[2].text set from storage arenaproject:selection view.skill.name
data modify storage arenaproject:selection view.dialog.title[2].color set from storage arenaproject:selection view.type.color

# Icona e riassunto
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:item",item:{id:"minecraft:stone"},description:{contents:{text:"",color:"gray"},width:250},show_decorations:false,show_tooltip:false}
data modify storage arenaproject:selection view.dialog.body[0].item.id set from storage arenaproject:selection view.skill.item
data modify storage arenaproject:selection view.dialog.body[0].description.contents.text set from storage arenaproject:selection view.skill.summary

# Cosa fa
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"ᴄᴏꜱᴀ ꜰᴀ",bold:true}]}
data modify storage arenaproject:selection view.dialog.body[-1].contents[1].color set from storage arenaproject:selection view.type.color
data modify storage arenaproject:selection view.lines set from storage arenaproject:selection view.skill.description
function arenaproject:selection/dialog/pages/ability_line

# Statistiche
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"ꜱᴛᴀᴛɪꜱᴛɪᴄʜᴇ",bold:true}]}
data modify storage arenaproject:selection view.dialog.body[-1].contents[1].color set from storage arenaproject:selection view.type.color
data modify storage arenaproject:selection view.lines set from storage arenaproject:selection view.skill.stats
function arenaproject:selection/dialog/pages/ability_stat

# Conferma (confirm + index) e Indietro (pagina del tipo)
data modify storage arenaproject:selection view.type.confirmCode set compute default integer arenaproject:selection/view/confirm_code
function arenaproject:selection/dialog/pages/ability_buttons with storage arenaproject:selection view.type

function arenaproject:selection/dialog/show with storage arenaproject:selection view
