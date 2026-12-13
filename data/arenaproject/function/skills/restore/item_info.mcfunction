##########################################################
## Chiamata da arenaproject:skills/restore/macro_call   ##
## Esecutore: il giocatore                              ##
## Macro: temporary.restore (itemIndex, itemDye,        ##
## itemDisplay, itemName, itemNameColor, skillTYPE_txt) ##
## Rimette l'abilità pronta nel suo slot                ##
##########################################################

# Via il vetro, ovunque sia
$function arenaproject:skills/auxiliary/slots/clean {slot:$(itemIndex),type:"$(skillTYPE_txt)"}

$item replace entity @s hotbar.$(itemIndex) with $(itemDye)[minecraft:item_model="$(itemDisplay)",minecraft:custom_name=[{"text":"$(itemName)","color":"$(itemNameColor)","bold":true,"italic":false}],minecraft:blocks_attacks={},minecraft:custom_data={skill:{$(skillTYPE_txt):1b}}]

# Copia per slots/fix
$function arenaproject:skills/auxiliary/slots/save {slot:$(itemIndex)}
