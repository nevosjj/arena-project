###############################################################
## Chiamata da arenaproject:tick/skills                      ##
## Esecutore: una spina dello scoppio                        ##
## Parte quando il client l'ha già vista ferma, poi sparisce ##
###############################################################

scoreboard players remove @s ap.animation 1
execute if score @s ap.animation matches 7 run function arenaproject:skills/list/ultimate/cactus_armor/launch
execute if score @s ap.animation matches ..0 run kill @s
