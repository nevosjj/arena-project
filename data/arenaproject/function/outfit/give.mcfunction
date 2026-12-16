##########################################################
## Chiamata da arenaproject:outfit/equip                ##
## Macro: arenaproject:outfit temp (material, head)     ##
## Esecutore: un giocatore della partita                ##
## Petto, gambe e piedi di <material>, testa <head>     ##
## (niente con "none"). Oggetti solo estetici:          ##
## attribute_modifiers vuoti (niente armatura, i danni  ##
## restano quelli di Arena), indistruttibili, con la    ##
## maledizione del legame (non si tolgono), senza       ##
## luccichio né tooltip. custom_data ap_outfit          ##
##########################################################

$item replace entity @s armor.chest with $(material)_chestplate[attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
$item replace entity @s armor.legs with $(material)_leggings[attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
$item replace entity @s armor.feet with $(material)_boots[attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]

# Testa: un blocco qualsiasi si vede in testa
item replace entity @s armor.head with air
$execute unless data storage arenaproject:outfit temp{head:"none"} run item replace entity @s armor.head with $(head)[attribute_modifiers=[],enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
