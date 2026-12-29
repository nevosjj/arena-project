#######################################################################
## Chiamata da arenaproject:skills/list/support/power_song/play      ##
## Esecutore e posizione: il giocatore che suona                     ##
## Melodia 2, la carica (20 tick): galoppo di chitarra e basso, solo ##
## note base e quinte, con grancassa e rullante. Re Re Re, Fa,       ##
## Re Re, Sol, La                                                    ##
#######################################################################

# Re (tre colpi al galoppo)
execute if score @s ap.melody.song matches 1 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 1 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 1 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 4 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 4 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 4 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 4 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 6 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 6 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 6 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 6 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Fa
execute if score @s ap.melody.song matches 8 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song matches 8 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.414
execute if score @s ap.melody.song matches 8 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song matches 8 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Re (due colpi)
execute if score @s ap.melody.song matches 11 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 11 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 11 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 11 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 11 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 14 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 14 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 14 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 14 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Sol, La
execute if score @s ap.melody.song matches 16 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.song matches 16 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.587
execute if score @s ap.melody.song matches 16 run playsound block.note_block.bass voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.song matches 16 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6
execute if score @s ap.melody.song matches 18 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 18 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.782
execute if score @s ap.melody.song matches 18 run playsound block.note_block.bass voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 18 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.6

# Rullante
execute if score @s ap.melody.song matches 6 run playsound block.note_block.snare voice @a ~ ~ ~ 0.7 1
execute if score @s ap.melody.song matches 16 run playsound block.note_block.snare voice @a ~ ~ ~ 0.7 1
