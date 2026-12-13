#################################################################
## Chiamata da arenaproject:skills/activations/flow/generic || ##
## arenaproject:skills/cooldowns/delayed/start ||              ##
## arenaproject:match/round/end_selection                      ##
## Esecutore: il giocatore                                     ##
## Macro: hotbarIndex, skillTYPE_txt,                          ##
## glassItem, glassName, glassColor                            ##
## Mette un vetro al posto dell'abilità:                       ##
## fa capire che non è disponibile                             ##
#################################################################

## RIMOZIONE Item
# Per tipo e non dalla mano principale: usata dalla mano sinistra, spariva l'oggetto tenuto nell'altra
$function arenaproject:skills/auxiliary/slots/clean {slot:$(hotbarIndex),type:"$(skillTYPE_txt)"}

## INSERIMENTO Item di non disponibilità
# glassItem, glassName, glassColor: impostati in arenaproject:skills/activations/flow/generic || cooldown
$item replace entity @s hotbar.$(hotbarIndex) with $(glassItem)[custom_data={ap_slot:$(hotbarIndex)},custom_name=[{"text":"$(glassName)","color":"$(glassColor)","bold":true,"italic":false}]]

# Copia per slots/fix
$function arenaproject:skills/auxiliary/slots/save {slot:$(hotbarIndex)}

## TAG ESCLUSIVO
# Support, Utility, Ultimate
# OFFENSIVE = NO
tag @s remove execute_item_removal
