###################################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/tick, ogni 3 tick ##
## Esecutore: il melone                                                          ##
## Un quarto di giro in avanti. Il quarto fatto torna in                         ##
## fondo alla lista (data.spin)                                                  ##
###################################################################################

scoreboard players set @s ap.duration.offensive 3
data modify entity @s transformation.left_rotation set from entity @s data.spin[0]
data modify entity @s data.spin append from entity @s data.spin[0]
data remove entity @s data.spin[0]
data merge entity @s {start_interpolation:0,interpolation_duration:3}
