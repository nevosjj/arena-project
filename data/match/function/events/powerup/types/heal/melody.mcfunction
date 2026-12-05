############################################################
## Chiamata da match:events/powerup/logic/melody          ##
## Esecutore: il marker in anteprima                      ##
## Melodia della Cura: arpeggio maggiore ascendente e     ##
## luminoso (campanelle). Nota N al tick X di             ##
## powerup.melody, sentita da tutti.                      ##
############################################################

execute if score @s powerup.melody matches 2 as @a at @s run playsound block.note_block.chime voice @s ~ ~ ~ 1 0.707
execute if score @s powerup.melody matches 5 as @a at @s run playsound block.note_block.chime voice @s ~ ~ ~ 1 0.891
execute if score @s powerup.melody matches 8 as @a at @s run playsound block.note_block.chime voice @s ~ ~ ~ 1 1.059
execute if score @s powerup.melody matches 11 as @a at @s run playsound block.note_block.chime voice @s ~ ~ ~ 1 1.414
execute if score @s powerup.melody matches 11 as @a at @s run playsound block.note_block.bell voice @s ~ ~ ~ 0.6 1.414
