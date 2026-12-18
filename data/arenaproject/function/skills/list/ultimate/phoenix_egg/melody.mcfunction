####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick ##
## Esecutore e posizione: l'evocazione appena nata                ##
## Melodia dell'evocazione, cortissima (5 tick) e sentita da      ##
## tutti, solo note: Re, Fa, poi Sol# e Si insieme (accordo       ##
## diminuito, resta sospeso: è arrivata una minaccia).            ##
## ap.melody.phoenix = tick                                       ##
####################################################################

scoreboard players add @s ap.melody.phoenix 1

# Re, Fa
execute if score @s ap.melody.phoenix matches 1 run playsound block.note_block.harp voice @a ~ ~ ~ 2 0.794
execute if score @s ap.melody.phoenix matches 1 run playsound block.note_block.bass voice @a ~ ~ ~ 2 0.794
execute if score @s ap.melody.phoenix matches 3 run playsound block.note_block.harp voice @a ~ ~ ~ 2 0.944
execute if score @s ap.melody.phoenix matches 3 run playsound block.note_block.bass voice @a ~ ~ ~ 2 0.944

# Sol# e Si
execute if score @s ap.melody.phoenix matches 5 run playsound block.note_block.harp voice @a ~ ~ ~ 2 1.122
execute if score @s ap.melody.phoenix matches 5 run playsound block.note_block.harp voice @a ~ ~ ~ 2 1.335
execute if score @s ap.melody.phoenix matches 5 run playsound block.note_block.bass voice @a ~ ~ ~ 2 1.122

execute if score @s ap.melody.phoenix matches 5.. run scoreboard players reset @s ap.melody.phoenix
