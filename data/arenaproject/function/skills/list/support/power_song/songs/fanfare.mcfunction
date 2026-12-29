#########################################################################
## Chiamata da arenaproject:skills/list/support/power_song/play        ##
## Esecutore e posizione: il giocatore che suona                       ##
## Melodia 3, la fanfara (20 tick): trombe. Tre Re di richiamo e un La ##
## tenuto, poi La# La# Do Re con gli accordi che salgono fino al Re    ##
#########################################################################

# Richiamo: Re, Re, Re, La (accordo vuoto Re-La)
execute if score @s ap.melody.song matches 1 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 3 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 5 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 7 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 7 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 7 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 7 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 7 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Salita: La# (con Fa), La#, Do (con Sol)
execute if score @s ap.melody.song matches 11 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song matches 11 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.260
execute if score @s ap.melody.song matches 11 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.630
execute if score @s ap.melody.song matches 11 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.630
execute if score @s ap.melody.song matches 11 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 13 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.260
execute if score @s ap.melody.song matches 15 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.song matches 15 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.414
execute if score @s ap.melody.song matches 15 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.707
execute if score @s ap.melody.song matches 15 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.707
execute if score @s ap.melody.song matches 15 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Arrivo: Re, La, Re
execute if score @s ap.melody.song matches 17 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 17 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 17 run playsound block.note_block.trumpet voice @a ~ ~ ~ 1 1.587
execute if score @s ap.melody.song matches 17 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 17 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 17 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
