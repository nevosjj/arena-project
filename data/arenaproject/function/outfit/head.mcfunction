##########################################################
## Chiamata da arenaproject:outfit/give                 ##
## Macro: arenaproject:outfit temp (head)               ##
## Esecutore: un giocatore della partita                ##
## Blocco in testa (mai "none": lo controlla give).     ##
## Stessi componenti dell'armatura                      ##
##########################################################

$item replace entity @s armor.head with $(head)[attribute_modifiers=[],enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
