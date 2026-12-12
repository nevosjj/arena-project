##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Utilità pronta: ritmo tecnico di hat e snare, chiuso ##
## dalla lampada di rame (6 tick)                       ##
##########################################################

scoreboard players add @s ap.melody.util 1
execute if score @s ap.melody.util matches 1 run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.891
execute if score @s ap.melody.util matches 3 run playsound block.note_block.pling voice @s ~ ~ ~ 1 1.122
execute if score @s ap.melody.util matches 3 run playsound entity.camel.dash_ready voice @s ~ ~ ~ 1 0.72
execute if score @s ap.melody.util matches 3.. run scoreboard players reset @s ap.melody.util
