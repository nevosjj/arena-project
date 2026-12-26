##########################################################
## Chiamata da cactus_armor/sprout || cactus_armor/seed ##
## Esecutore: un pezzo di cactus ancora minuscolo       ##
## Cresce fino alle sue misure                          ##
##########################################################

tag @s remove cactus_armor.bud
data modify entity @s transformation.translation set from entity @s data.grown.translation
data modify entity @s transformation.scale set from entity @s data.grown.scale
data merge entity @s {start_interpolation:0,interpolation_duration:5}
