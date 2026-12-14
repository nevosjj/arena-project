###############################################################
## Chiamata da arenaproject:effects/stun/apply || tick       ##
## Esecutore: il giocatore stordito, in combattimento        ##
## Una patata in ogni slot della hotbar. Gli oggetti veri    ##
## restano nelle copie dell'ender chest (slots/save): se nel ##
## frattempo una ricarica finisce, si aggiorna la copia e    ##
## qui si ricopre lo slot. Li rimette effects/stun/end       ##
###############################################################

# Patate buttate o passate nella mano sinistra
execute at @s as @e[type=item,distance=..16] if items entity @s contents *[custom_data~{ap_stun:1b}] run kill @s
execute if items entity @s weapon.offhand * run item replace entity @s weapon.offhand with air

execute unless items entity @s hotbar.0 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:0}
execute unless items entity @s hotbar.1 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:1}
execute unless items entity @s hotbar.2 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:2}
execute unless items entity @s hotbar.3 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:3}
execute unless items entity @s hotbar.4 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:4}
execute unless items entity @s hotbar.5 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:5}
execute unless items entity @s hotbar.6 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:6}
execute unless items entity @s hotbar.7 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:7}
execute unless items entity @s hotbar.8 *[custom_data~{ap_stun:1b}] run function arenaproject:effects/stun/item {slot:8}
