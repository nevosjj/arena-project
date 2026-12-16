#############################################################
## Chiamata da arenaproject:powerup/logic/preview_tick     ##
## Esecutore: il marker in anteprima                       ##
## Macro: i data del marker (type)                         ##
## Melodia dell'annuncio, uguale per tutti i tipi e        ##
## sentita da tutti: due gruppi di 3 colpi di rullante     ##
## (tick 1-3 e 5-7 di ap.powerup.melody), poi al tick 8 il ##
## suono del tipo (types/<tipo>/melody)                    ##
#############################################################

execute if score @s ap.powerup.melody matches 1 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1.2
execute if score @s ap.powerup.melody matches 3 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1
execute if score @s ap.powerup.melody matches 5 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 0.9
execute if score @s ap.powerup.melody matches 9 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1.2
execute if score @s ap.powerup.melody matches 11 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1
execute if score @s ap.powerup.melody matches 13 as @a at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 0.9

# Suono del tipo
$execute if score @s ap.powerup.melody matches 15 run function arenaproject:powerup/types/$(type)/melody
