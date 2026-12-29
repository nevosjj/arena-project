####################################################################
## Chiamata da arenaproject:tick/skills, finita la canzone        ##
## Esecutore e posizione: chi suonava                             ##
## L'adrenalina che cala: quattro pling che scendono e rallentano ##
## (Re, La, Fa, Re, 10 tick), sentiti da tutti. Parte con         ##
## ap.melody.song_end = 0                                         ##
####################################################################

scoreboard players add @s ap.melody.song_end 1
execute if score @s ap.melody.song_end matches 1 run playsound block.note_block.pling voice @a ~ ~ ~ 1 1.587
execute if score @s ap.melody.song_end matches 3 run playsound block.note_block.pling voice @a ~ ~ ~ 1 1.189
execute if score @s ap.melody.song_end matches 6 run playsound block.note_block.pling voice @a ~ ~ ~ 1 0.944
execute if score @s ap.melody.song_end matches 10 run playsound block.note_block.pling voice @a ~ ~ ~ 1 0.794
execute if score @s ap.melody.song_end matches 10.. run scoreboard players reset @s ap.melody.song_end
