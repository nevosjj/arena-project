#########################################################################
## Chiamata da arenaproject:effects/barrier/shell/{open,flash}         ##
## Esecutore: una parete di luce                                       ##
## Si accende di colpo; al tick dopo comincia a spegnersi (shell/fade) ##
#########################################################################

data merge entity @s {start_interpolation:0,interpolation_duration:0,background:-1056967760}
tag @s add barrier.lit
