##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Utilità pronta: ritmo tecnico di hat e snare, chiuso ##
## dalla lampada di rame (6 tick)                       ##
##########################################################

scoreboard players add @s ap.melody.util 1
execute if score @s ap.melody.util matches 1 run playsound block.note_block.hat voice @s ~ ~ ~ 1 1.2
execute if score @s ap.melody.util matches 3 run playsound block.note_block.snare voice @s ~ ~ ~ 1 1.4
execute if score @s ap.melody.util matches 4 run playsound block.note_block.hat voice @s ~ ~ ~ 1 1.7
execute if score @s ap.melody.util matches 6 run playsound block.copper_bulb.place voice @s ~ ~ ~ 1 1.2
execute if score @s ap.melody.util matches 6.. run scoreboard players reset @s ap.melody.util
