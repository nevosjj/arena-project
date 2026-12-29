######################################################################
## Chiamata da arenaproject:skills/list/support/power_song/play     ##
## Esecutore e posizione: il giocatore che suona                    ##
## Melodia 1, la cascata (20 tick, Re minore): una nota a tick, dal ##
## Fa acuto giù fino al La grave e di nuovo su, come le dita che    ##
## scorrono sui tasti. Chitarra per il corpo, xilofono per lo       ##
## stacco, basso e grancassa a ogni cambio di direzione             ##
######################################################################

# Discesa: Fa, Mi, Re, Do, La#, La, Sol, Fa, Mi, Re
execute if score @s ap.melody.song matches 1 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.888
execute if score @s ap.melody.song matches 1 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.888
execute if score @s ap.melody.song matches 2 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.782
execute if score @s ap.melody.song matches 2 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.782
execute if score @s ap.melody.song matches 3 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.587
execute if score @s ap.melody.song matches 3 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.587
execute if score @s ap.melody.song matches 4 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.414
execute if score @s ap.melody.song matches 4 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.414
execute if score @s ap.melody.song matches 5 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.260
execute if score @s ap.melody.song matches 5 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.260
execute if score @s ap.melody.song matches 6 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 6 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.189
execute if score @s ap.melody.song matches 7 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.song matches 7 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.059
execute if score @s ap.melody.song matches 8 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song matches 8 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.944
execute if score @s ap.melody.song matches 9 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.891
execute if score @s ap.melody.song matches 9 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.891
execute if score @s ap.melody.song matches 10 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 10 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.794

# Risalita: La, Do, Re, Mi, Fa, Sol, La, Do, Re, Fa
execute if score @s ap.melody.song matches 11 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.595
execute if score @s ap.melody.song matches 11 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.595
execute if score @s ap.melody.song matches 12 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.707
execute if score @s ap.melody.song matches 12 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.707
execute if score @s ap.melody.song matches 13 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 13 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.794
execute if score @s ap.melody.song matches 14 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.891
execute if score @s ap.melody.song matches 14 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.891
execute if score @s ap.melody.song matches 15 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song matches 15 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 0.944
execute if score @s ap.melody.song matches 16 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.059
execute if score @s ap.melody.song matches 16 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.059
execute if score @s ap.melody.song matches 17 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song matches 17 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.189
execute if score @s ap.melody.song matches 18 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.414
execute if score @s ap.melody.song matches 18 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.414
execute if score @s ap.melody.song matches 19 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.587
execute if score @s ap.melody.song matches 19 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.587
execute if score @s ap.melody.song matches 20 run playsound block.note_block.guitar voice @a ~ ~ ~ 1 1.888
execute if score @s ap.melody.song matches 20 run playsound block.note_block.xylophone voice @a ~ ~ ~ 0.5 1.888

# Basso e grancassa: Re, La#, La, Do
execute if score @s ap.melody.song matches 1 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song matches 1 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.8
execute if score @s ap.melody.song matches 6 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.630
execute if score @s ap.melody.song matches 11 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.595
execute if score @s ap.melody.song matches 11 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.8
execute if score @s ap.melody.song matches 16 run playsound block.note_block.bass voice @a ~ ~ ~ 1 0.707
execute if score @s ap.melody.song matches 16 run playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.8
