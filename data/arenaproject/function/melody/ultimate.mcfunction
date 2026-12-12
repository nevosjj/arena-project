##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Suprema pronta: campane solenni in salita (nota      ##
## base, quinta, ottava), chiuse dal faro (7 tick)      ##
##########################################################

scoreboard players add @s ap.melody.ult 1
execute if score @s ap.melody.ult matches 1 run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.891
execute if score @s ap.melody.ult matches 3 run playsound block.note_block.pling voice @s ~ ~ ~ 1 1.122
execute if score @s ap.melody.ult matches 3 run playsound item.trident.thunder voice @s ~ ~ ~ 1 1.2
execute if score @s ap.melody.ult matches 3.. run scoreboard players reset @s ap.melody.ult
