##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore e posizione: il giocatore                  ##
## Supporto pronta: accordo maggiore di pling che sale, ##
## chiuso dalla risonanza dell'ametista (7 tick)        ##
##########################################################

scoreboard players add @s ap.melody.supp 1
execute if score @s ap.melody.supp matches 1 run playsound block.note_block.pling voice @s ~ ~ ~ 1 0.891
execute if score @s ap.melody.supp matches 3 run playsound block.note_block.pling voice @s ~ ~ ~ 1 1.122
execute if score @s ap.melody.supp matches 3 run playsound block.amethyst_block.resonate voice @s ~ ~ ~ 1 1.7
execute if score @s ap.melody.supp matches 3.. run scoreboard players reset @s ap.melody.supp
