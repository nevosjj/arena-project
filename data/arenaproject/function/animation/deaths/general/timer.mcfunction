########################################################
## Chiamata da arenaproject:tick/main                 ##
## Esecutore: il marker del timer (death.timer)       ##
## A 0 chiude il round (animation/deaths/general/end) ##
########################################################

scoreboard players remove @s ap.animation 1
execute if score @s ap.animation matches ..0 run function arenaproject:animation/deaths/general/end with entity @s data
