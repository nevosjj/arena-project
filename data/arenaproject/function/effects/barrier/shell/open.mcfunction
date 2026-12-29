###############################################################
## Chiamata da arenaproject:effects/barrier/shell/follow     ##
## Esecutore: il vetro appena nato | Macro: i suoi data (ID) ##
## Si apre in 4 tick, con un lampo su tutte le pareti        ##
###############################################################

tag @s add barrier.opened
data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.06f,0f],scale:[1.16f,2.08f,1.16f]}}
$execute as @e[type=text_display,tag=barrier.wall,scores={ap.ID=$(ID)}] run function arenaproject:effects/barrier/shell/light
