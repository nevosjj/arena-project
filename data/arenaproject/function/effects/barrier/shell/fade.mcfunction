###########################################################
## Chiamata da arenaproject:effects/barrier/shell/follow ##
## Esecutore: una parete accesa nel tick prima           ##
## Si spegne in 7 tick                                   ##
###########################################################

data merge entity @s {start_interpolation:0,interpolation_duration:7,background:16774064}
tag @s remove barrier.lit
