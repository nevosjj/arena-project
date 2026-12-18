################################################################
## Chiamata da arenaproject:tick/skills                       ##
## Esecutore: un fiore appena nato (senza cactus_shield.open) ##
## Al secondo tick di vita si apre                            ##
################################################################

scoreboard players add @s ap.animation 1
execute if score @s ap.animation matches ..1 run return 0
tag @s add cactus_shield.open
data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.45f,1.9f,-0.45f],scale:[0.9f,0.9f,0.9f]}}
