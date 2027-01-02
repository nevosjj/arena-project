################################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/fly, ogni 3 tick ##
## Esecutore e posizione: l'incudine                                          ##
## Un quarto di giro in avanti. Il quarto fatto torna in fondo                ##
## alla lista (data.spin). Ronzio della corda che si srotola                  ##
################################################################################

data modify entity @s transformation.left_rotation set from entity @s data.spin[0]
data modify entity @s data.spin append from entity @s data.spin[0]
data remove entity @s data.spin[0]
data merge entity @s {start_interpolation:0,interpolation_duration:3}
playsound entity.fishing_bobber.retrieve player @a ~ ~ ~ 0.8 1.6
