#################################################################
## Chiamata da arenaproject:effects/stun/items                 ##
## Esecutore: il giocatore stordito | Macro: slot (0-8)        ##
## Uovo di pollo solo nell'aspetto (item_model): sotto è una   ##
## patata velenosa, perché un uovo vero può far nascere polli. ##
## Senza consumable e food non si può mangiare                 ##
#################################################################

$item replace entity @s hotbar.$(slot) with poisonous_potato[minecraft:item_model="minecraft:chicken_spawn_egg",!minecraft:consumable,!minecraft:food,minecraft:custom_data={ap_stun:1b},minecraft:custom_name=[{"text":"STORDITO","color":"dark_red","bold":true,"italic":false}]]
