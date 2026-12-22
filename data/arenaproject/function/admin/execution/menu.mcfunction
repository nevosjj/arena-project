############################################################
## Chiamata da arenaproject:cmd (dialog)                  ##
## /function arenaproject:admin/execution/menu            ##
## Esecutore: l'admin                                     ##
## Pagina dei giustiziamenti: un pulsante per ogni scelta ##
## del catalogo (arenaproject:cosmetics catalog, slot     ##
## execution), che ne mostra l'anteprima                  ##
## (admin/execution/preview). Indietro: arenaproject:cmd  ##
############################################################

execute unless data storage arenaproject:cosmetics catalog[{id:"execution"}].choices[0] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Catalogo dei giustiziamenti assente: serve un /reload.","color":"gray","bold":false}]

data modify storage arenaproject:admin page set value {type:"minecraft:multi_action",title:[{text:"ɢɪᴜꜱᴛɪᴢɪᴀᴍᴇɴᴛɪ ",color:"gray"},{text:"ᴀᴅᴍɪɴ",color:"dark_red",bold:true}],body:[{type:"minecraft:plain_message",width:300,contents:[{text:"Anteprima a 3 blocchi davanti a te, con la tua testa. ",color:"gray"},{text:"Nessuno muore.",color:"light_purple"}]}],columns:2,pause:false,after_action:"close",actions:[],exit_action:{label:{text:"Indietro",color:"gray"},width:150,action:{type:"minecraft:show_dialog",dialog:"arenaproject:cmd"}}}
data modify storage arenaproject:admin loop set from storage arenaproject:cosmetics catalog[{id:"execution"}].choices
function arenaproject:admin/execution/menu_loop
function arenaproject:admin/execution/show with storage arenaproject:admin
data remove storage arenaproject:admin page
