###########################################################################
## Chiamata da arenaproject:effects/disarm/apply || tick                 ##
## Esecutore: il giocatore disarmato, in combattimento                   ##
## Segnaposto al posto della spada. La spada vera resta nella copia      ##
## dell'ender chest (slots/save): se intanto un'abilità la ridà (fine di ##
## Zanne cremisi) si aggiorna la copia e qui si ricopre lo slot.         ##
## La rimette arenaproject:effects/disarm/end                            ##
###########################################################################

execute if items entity @s hotbar.0 *[custom_data~{ap_disarm:1b}] run return 0

function arenaproject:effects/disarm/drop_item
function arenaproject:skills/auxiliary/slots/clean {slot:0,type:"offensive"}
execute at @s as @e[type=item,distance=..16] if items entity @s contents *[custom_data~{skill:{offensive:1b}}] run kill @s
item replace entity @s hotbar.0 with gray_stained_glass_pane[custom_data={ap_disarm:1b},custom_name=[{"text":"DISARMATO","color":"dark_red","bold":true,"italic":false}]]
