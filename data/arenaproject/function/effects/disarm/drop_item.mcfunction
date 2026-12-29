######################################################################
## Chiamata da arenaproject:effects/disarm/clear || items           ##
## Esecutore: il giocatore                                          ##
## Toglie il segnaposto, ovunque sia finito (anche buttato a terra) ##
######################################################################

clear @s *[custom_data~{ap_disarm:1b}]
execute at @s as @e[type=item,distance=..16] if items entity @s contents *[custom_data~{ap_disarm:1b}] run kill @s
