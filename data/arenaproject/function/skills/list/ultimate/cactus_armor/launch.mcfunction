#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/flight ##
## Esecutore: una spina appena nata                                  ##
## Vola in fuori fino al raggio del danno (5 blocchi in 5 tick,      ##
## li interpola il client)                                           ##
#######################################################################

data modify entity @s transformation.translation[2] set value 4.5f
data merge entity @s {start_interpolation:0,interpolation_duration:5}
