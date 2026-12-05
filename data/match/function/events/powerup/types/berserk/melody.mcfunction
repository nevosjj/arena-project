############################################################
## Chiamata da match:events/powerup/logic/melody          ##
## Esecutore: il marker in anteprima                      ##
## Melodia della Furia: giro di basso minore, cupo, con   ##
## tamburo. Nota N al tick X di powerup.melody, sentita   ##
## da tutti.                                              ##
############################################################

execute if score @s powerup.melody matches 2 as @a at @s run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.6
execute if score @s powerup.melody matches 4 as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.749
execute if score @s powerup.melody matches 6 as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.749
execute if score @s powerup.melody matches 9 as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.891
execute if score @s powerup.melody matches 12 as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.841
execute if score @s powerup.melody matches 15 as @a at @s run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s powerup.melody matches 15 as @a at @s run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 1 0.5
execute if score @s powerup.melody matches 15 as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.749
