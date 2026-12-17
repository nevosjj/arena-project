##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Copia per la lobby: nevlobby:melody/songs/rebirth    ##
## Esecutore e posizione: il giocatore che rinasce      ##
## Rinascita dall'Uovo di fenice: esplosione, tre       ##
## gruppi di accordi di arpa che salgono e accelerano,  ##
## trillo finale e ruggito del drago (41 tick). Si      ##
## sente da tutti, dalla posizione del giocatore.       ##
## Si fa partire con ap.melody.rebirth = 0              ##
##########################################################

scoreboard players add @s ap.melody.rebirth 1

# Esplosione e La# (un colpo ogni 3 tick)
execute if score @s ap.melody.rebirth matches 1 run playsound entity.generic.explode voice @a ~ ~ ~ 1 1
execute if score @s ap.melody.rebirth matches 1 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.630
execute if score @s ap.melody.rebirth matches 4 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.630
execute if score @s ap.melody.rebirth matches 7 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.630

# Si e Mi (ogni 3 tick)
execute if score @s ap.melody.rebirth matches 10 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.667
execute if score @s ap.melody.rebirth matches 10 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.841
execute if score @s ap.melody.rebirth matches 13 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.667
execute if score @s ap.melody.rebirth matches 13 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.841
execute if score @s ap.melody.rebirth matches 16 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.667
execute if score @s ap.melody.rebirth matches 16 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.841

# Do#, Fa, Sol# (ogni 2 tick, il primo dopo 3)
execute if score @s ap.melody.rebirth matches 19 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.749
execute if score @s ap.melody.rebirth matches 19 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.rebirth matches 19 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.122
execute if score @s ap.melody.rebirth matches 21 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.749
execute if score @s ap.melody.rebirth matches 21 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.rebirth matches 21 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.122
execute if score @s ap.melody.rebirth matches 23 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.749
execute if score @s ap.melody.rebirth matches 23 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.rebirth matches 23 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.122
execute if score @s ap.melody.rebirth matches 25 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.749
execute if score @s ap.melody.rebirth matches 25 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.rebirth matches 25 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.122

# Trillo: Mi, Sol, La#, Re# a ogni tick (7 volte)
execute if score @s ap.melody.rebirth matches 27..33 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.841
execute if score @s ap.melody.rebirth matches 27..33 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.rebirth matches 27..33 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.260
execute if score @s ap.melody.rebirth matches 27..33 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.682

# Chiusura: pipistrello e ruggito del drago
execute if score @s ap.melody.rebirth matches 41 run playsound entity.bat.hurt voice @a ~ ~ ~ 0.8 1.29
execute if score @s ap.melody.rebirth matches 41 run playsound entity.ender_dragon.growl voice @a ~ ~ ~ 1 1.27
execute if score @s ap.melody.rebirth matches 41.. run scoreboard players reset @s ap.melody.rebirth
