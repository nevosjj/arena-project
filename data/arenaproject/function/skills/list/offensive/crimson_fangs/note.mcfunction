#######################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/tick ##
## Esecutore e posizione: il giocatore                               ##
## Attivazione: la prima nota la suona init (basso, Mi bemolle),     ##
## poi qui il ringhio (2 tick) e la seconda, più grave (Do, 4 tick). ##
## Si sentono da tutti                                               ##
#######################################################################

scoreboard players add @s ap.melody.fangs 1
execute if score @s ap.melody.fangs matches 2 run playsound minecraft:entity.wolf_angry.growl voice @a ~ ~ ~ 1 1.5
execute if score @s ap.melody.fangs matches 4 run playsound minecraft:block.note_block.bass voice @a ~ ~ ~ 1 0.707
execute if score @s ap.melody.fangs matches 4.. run scoreboard players reset @s ap.melody.fangs
