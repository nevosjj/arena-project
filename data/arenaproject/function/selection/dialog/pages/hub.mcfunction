##########################################################################################
## Chiamata da arenaproject:selection/dialog/route (codice 1)                           ##
## || arenaproject:selection/phase/start || arenaproject:selection/npc/interact         ##
## || arenaproject:selection/dialog/after_pick || arenaproject:admin/main/change_skills ##
## Esecutore: il giocatore                                                              ##
## Hub: un pulsante per tipo con la scelta attuale,                                     ##
## più Casuale se mancano dei tipi                                                      ##
##########################################################################################

function arenaproject:selection/dialog/base
data modify storage arenaproject:selection view.dialog.title set value [{text:"ꜱᴇʟᴇᴢɪᴏɴᴇ ",color:"gray"},{text:"ᴀʙɪʟɪᴛÀ",color:"gold",bold:true}]
data modify storage arenaproject:selection view.dialog.body append value {type:"minecraft:plain_message",width:300,contents:{text:"Scegli un'abilità per ogni tipo.\nPuoi cambiarla dall'NPC fino all'apertura dei cancelli.",color:"gray"}}
execute if entity @s[tag=selection.admin] run data modify storage arenaproject:selection view.dialog.body[0].contents.text set value "Cambio abilità admin: vale da subito.\nGli item delle abilità si aggiornano alla prossima ricarica."

# Un pulsante per tipo
function arenaproject:selection/dialog/load_type {t:1,i:0}
function arenaproject:selection/dialog/pages/hub_type with storage arenaproject:selection view.type
function arenaproject:selection/dialog/load_type {t:2,i:0}
function arenaproject:selection/dialog/pages/hub_type with storage arenaproject:selection view.type
function arenaproject:selection/dialog/load_type {t:3,i:0}
function arenaproject:selection/dialog/pages/hub_type with storage arenaproject:selection view.type
function arenaproject:selection/dialog/load_type {t:4,i:0}
function arenaproject:selection/dialog/pages/hub_type with storage arenaproject:selection view.type

# Casuale (solo se manca almeno un tipo)
execute unless entity @s[tag=!must_select.offensive,tag=!must_select.utility,tag=!must_select.support,tag=!must_select.ultimate] run function arenaproject:selection/dialog/pages/hub_random

# Chiudi (anche ESC): codice 7, il server risponde con dialog/release
data modify storage arenaproject:selection view.dialog.exit_action set value {label:{text:"Chiudi",color:"gray"},width:150,action:{type:"minecraft:run_command",command:"/trigger ap.selection.nav set 7"}}
function arenaproject:selection/dialog/show with storage arenaproject:selection view
