############################################################
## Chiamata da arenaproject:recording/dialog/pages/player ##
## Macro: arenaproject:recording_view stats               ##
## (le 18 statistiche)                                    ##
## Una sezione per categoria: sprite dell'item accanto    ##
## al titolo, sotto i valori                              ##
############################################################

# Danni
$data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/blaze_powder"},{text:" "},{text:"Danni",color:"red",bold:true},{text:"\nDanni di spada inflitti: ",color:"gray"},{text:"$(melee_inflicted)",color:"white"},{text:"\nCombo migliore: ",color:"gray"},{text:"$(best_combo)",color:"white"},{text:"\nAbilità inflitti: ",color:"gray"},{text:"$(ability_inflicted)",color:"white"},{text:"\nAlle evocazioni: ",color:"gray"},{text:"$(summon_damage_inflicted)",color:"white"}]}

# Difesa
$data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/iron_chestplate"},{text:" "},{text:"Difesa",color:"aqua",bold:true},{text:"\nDanni di spada ricevuti: ",color:"gray"},{text:"$(melee_damage_received)",color:"white"},{text:"\nAbilità ricevuti: ",color:"gray"},{text:"$(ability_damage_received)",color:"white"},{text:"\nTotali ricevuti: ",color:"gray"},{text:"$(total_damage_received)",color:"white"},{text:"\nDanni ridotti: ",color:"gray"},{text:"$(damage_halved)",color:"white"},{text:"\nAssorbiti dalla barriera: ",color:"gray"},{text:"$(barrier_absorbed)",color:"white"}]}

# Guarigione
$data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/golden_apple"},{text:" "},{text:"Guarigione",color:"green",bold:true},{text:"\nVita istantanea guarita: ",color:"gray"},{text:"$(instant_heal_received)",color:"white"},{text:"\nVita rigenerativa guarita: ",color:"gray"},{text:"$(regen_healed)",color:"white"},{text:"\nVita rigenerativa perduta: ",color:"gray"},{text:"$(regen_lost)",color:"white"},{text:"\nVita guarita totale: ",color:"gray"},{text:"$(total_heal_received)",color:"white"}]}

# Esperienza
$data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/experience_bottle"},{text:" "},{text:"Esperienza",color:"light_purple",bold:true},{text:"\nXP generata totale: ",color:"gray"},{text:"$(total_xp_generated)",color:"white"},{text:"\nXP generata con i secondi: ",color:"gray"},{text:"$(timer_xp_generated)",color:"white"},{text:"\nXP generata con i colpi di spada: ",color:"gray"},{text:"$(melee_xp_generated)",color:"white"},{text:"\nXP sprecata (oltre 100 XP): ",color:"gray"},{text:"$(xp_wasted)",color:"white"}]}

# Obiettivi
$data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/dragon_egg"},{text:" "},{text:"Obiettivi",color:"gold",bold:true},{text:"\nPower-up raccolti: ",color:"gray"},{text:"$(powerup_picked)",color:"white"}]}
