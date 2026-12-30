###############################################################
## Chiamata da arenaproject:powerup/logic/preview_tick       ##
## Esecutore: il marker in anteprima                         ##
## Melodia dell'annuncio, uguale per tutti i tipi e sentita  ##
## da tutti: due gruppi di 3 colpi di rullante (tick 1, 3, 5 ##
## e 9, 11, 13 di ap.powerup.melody)                         ##
###############################################################

execute if score @s ap.powerup.melody matches 1 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1.2
execute if score @s ap.powerup.melody matches 3 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1
execute if score @s ap.powerup.melody matches 5 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 0.9
execute if score @s ap.powerup.melody matches 9 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1.2
execute if score @s ap.powerup.melody matches 11 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 1
execute if score @s ap.powerup.melody matches 13 as @a[predicate=arenaproject:in_arena] at @s run playsound block.note_block.snare voice @s ~ ~ ~ 1 0.9
