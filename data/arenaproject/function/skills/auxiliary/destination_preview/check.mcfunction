#############################################################################
## Chiamata da arenaproject:tick/main                                      ##
## Esecutore e posizione: il giocatore                                     ##
## Se tiene in mano un'abilità pronta con technical.destinationPreview,    ##
## mostra solo a lui dove arriverebbe.                                     ##
## Per un'altra abilità: destinationPreview:1b nei suoi dati e una         ##
## funzione skills/list/<tipo>/<nome>/preview che trova il punto e chiama  ##
## destination_preview/draw lì                                             ##
## Tag <tipo>.destination_preview: selection/insertion/select/macro        ##
#############################################################################

execute if entity @s[tag=offensive.destination_preview] if items entity @s weapon.mainhand *[custom_data~{skill:{offensive:1b}}] run return run function arenaproject:skills/auxiliary/destination_preview/show {type:"offensive"}
execute if entity @s[tag=utility.destination_preview] if items entity @s weapon.mainhand *[custom_data~{skill:{utility:1b}}] run return run function arenaproject:skills/auxiliary/destination_preview/show {type:"utility"}
execute if entity @s[tag=support.destination_preview] if items entity @s weapon.mainhand *[custom_data~{skill:{support:1b}}] run return run function arenaproject:skills/auxiliary/destination_preview/show {type:"support"}
execute if entity @s[tag=ultimate.destination_preview] if items entity @s weapon.mainhand *[custom_data~{skill:{ultimate:1b}}] run return run function arenaproject:skills/auxiliary/destination_preview/show {type:"ultimate"}
