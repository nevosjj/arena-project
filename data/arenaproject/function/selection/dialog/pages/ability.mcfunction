#############################################################
## Chiamata da arenaproject:selection/dialog/route/ability ##
## Esecutore: il giocatore                                 ##
## Macro: arenaproject:selection view.type (id, index)     ##
## Dettaglio dell'abilità: costo o ricarica accanto        ##
## all'icona, poi la descrizione con i numeri dentro.      ##
## Con view.details (route/details) al posto della         ##
## descrizione ci sono i dettagli                          ##
#############################################################

# Abilità inesistente (codice scritto a mano o storage cambiato)
$execute unless data storage arenaproject:ability_data/$(id) skills[$(index)] run return run function arenaproject:selection/dialog/release
$data modify storage arenaproject:selection view.skill set from storage arenaproject:ability_data/$(id) skills[$(index)].display

function arenaproject:selection/dialog/base
data modify storage arenaproject:selection view.dialog.columns set value 2
data modify storage arenaproject:selection view.dialog.title set value [{text:""},{text:" "},{text:"",bold:true}]
data modify storage arenaproject:selection view.dialog.title[0] set from storage arenaproject:selection view.skill.icon
data modify storage arenaproject:selection view.dialog.title[2].text set from storage arenaproject:selection view.skill.name
data modify storage arenaproject:selection view.dialog.title[2].color set from storage arenaproject:selection view.type.color

# Icona, costo o ricarica
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:item",item:{id:"minecraft:stone"},description:{contents:{text:"",color:"gray",extra:[""]},width:250},show_decorations:false,show_tooltip:false}
data modify storage arenaproject:selection view.dialog.body[0].item.id set from storage arenaproject:selection view.skill.item
data modify storage arenaproject:selection view.dialog.body[0].description.contents.extra set from storage arenaproject:selection view.skill.cost

# Descrizione (frasi staccate) o dettagli (elenco)
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"",color:"gray",extra:[]}}
execute unless data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.lines set from storage arenaproject:selection view.skill.text
execute unless data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.separator set value {text:"\n\n"}
execute if data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.lines set from storage arenaproject:selection view.skill.details
execute if data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.separator set value {text:"\n• ",color:"dark_gray"}
function arenaproject:selection/dialog/pages/ability_line
execute unless data storage arenaproject:selection view.details run data remove storage arenaproject:selection view.dialog.body[-1].contents.extra[0]
execute if data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.dialog.body[-1].contents.extra prepend value {text:"ᴅᴇᴛᴛᴀɢʟɪ",bold:true}
execute if data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.dialog.body[-1].contents.extra[0].color set from storage arenaproject:selection view.type.color

# Conferma (confirm + index), Dettagli o Descrizione (base + index, + 2000 per i dettagli), Indietro (pagina del tipo)
data modify storage arenaproject:selection view.type.confirmCode set compute default integer arenaproject:selection/view/confirm_code
execute unless data storage arenaproject:selection view.details run data modify storage arenaproject:selection view.toggle set value 2000
data modify storage arenaproject:selection view.type.toggleCode set compute default integer arenaproject:selection/view/toggle_code
function arenaproject:selection/dialog/pages/ability_buttons with storage arenaproject:selection view.type

function arenaproject:selection/dialog/show with storage arenaproject:selection view
