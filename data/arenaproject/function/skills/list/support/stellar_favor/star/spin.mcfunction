########################################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/star/tick, ogni secondo ##
## Esecutore: un guscio di vetro                                                      ##
## Un quarto di giro in un secondo, al contrario dell'orbita. Il quarto fatto         ##
## torna in fondo alla lista (data.spin)                                              ##
########################################################################################

data modify entity @s transformation.right_rotation set from entity @s data.spin[0]
data modify entity @s data.spin append from entity @s data.spin[0]
data remove entity @s data.spin[0]
data merge entity @s {start_interpolation:0,interpolation_duration:20}
