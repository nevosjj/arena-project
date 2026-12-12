##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Suprema pronta: campane solenni in salita (nota      ##
## base, quinta, ottava), chiuse dal faro (7 tick)      ##
##########################################################

scoreboard players add @s ap.melody.ult 1
execute if score @s ap.melody.ult matches 1 run playsound block.note_block.bell voice @s ~ ~ ~ 1 0.707
execute if score @s ap.melody.ult matches 3 run playsound block.note_block.bell voice @s ~ ~ ~ 1 1.059
execute if score @s ap.melody.ult matches 5 run playsound block.note_block.bell voice @s ~ ~ ~ 1 1.414
execute if score @s ap.melody.ult matches 7 run playsound block.beacon.power_select voice @s ~ ~ ~ 1 2
execute if score @s ap.melody.ult matches 7.. run scoreboard players reset @s ap.melody.ult
