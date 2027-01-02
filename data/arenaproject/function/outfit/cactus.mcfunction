#################################################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/setup                            ##
## Esecutore: il caster                                                                        ##
## Armatura verde cactus con trim neri, finché l'abilità è attiva.                             ##
## La testa resta la sua. Stessi componenti di outfit/give.                                    ##
## Quella normale torna con outfit/equip (arenaproject:skills/list/ultimate/cactus_armor/stop) ##
#################################################################################################

item replace entity @s armor.chest with leather_chestplate[dyed_color=7054898,trim={material:"minecraft:netherite",pattern:"minecraft:rib"},attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
item replace entity @s armor.legs with leather_leggings[dyed_color=7054898,trim={material:"minecraft:netherite",pattern:"minecraft:silence"},attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
item replace entity @s armor.feet with leather_boots[dyed_color=7054898,trim={material:"minecraft:netherite",pattern:"minecraft:rib"},attribute_modifiers=[],unbreakable={},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,tooltip_display={hide_tooltip:true},custom_data={ap_outfit:1b}]
# Spinta (skills/auxiliary/impulse): un incantesimo in più sugli stivali
function arenaproject:skills/auxiliary/impulse/enable
