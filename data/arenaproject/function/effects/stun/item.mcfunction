##########################################################
## Chiamata da arenaproject:effects/stun/items          ##
## Esecutore: il giocatore stordito | Macro: slot (0-8) ##
## Senza consumable e food non si può mangiare          ##
##########################################################

$item replace entity @s hotbar.$(slot) with poisonous_potato[!minecraft:consumable,!minecraft:food,minecraft:custom_data={ap_stun:1b},minecraft:custom_name=[{"text":"STORDITO","color":"dark_red","bold":true,"italic":false}]]
