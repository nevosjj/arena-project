######################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/step ##
## Esecutore e posizione: il melone | Macro: bouncePower            ##
## Ha toccato un muro: più danno, finché ci sono rimbalzi buoni.    ##
## Finiti quelli, si rompe. Danno massimo: luccichio                ##
######################################################################

tag @s remove melon_cannon.wall
execute if score @s ap.temp3 matches ..0 run return run tag @s add melon_cannon.broken

# Danno
scoreboard players remove @s ap.temp3 1
$scoreboard players add @s ap.temp2 $(bouncePower)
execute store result entity @s data.power int 1 run scoreboard players get @s ap.temp2

function arenaproject:skills/list/offensive/melon_cannon/face

# Feedback: più acuto a ogni sponda
particle block{block_state:"minecraft:melon"} ~ ~ ~ 0.25 0.25 0.25 0 12 force
playsound block.wood.break player @a ~ ~ ~ 2 0.7
playsound entity.slime.jump player @a ~ ~ ~ 1.5 0.8
execute if score @s ap.temp3 matches 1.. run return run playsound block.note_block.banjo player @a ~ ~ ~ 2 1

# Danno massimo
playsound block.note_block.banjo player @a ~ ~ ~ 2 1.5
playsound block.amethyst_block.place player @a ~ ~ ~ 2 1.4
item replace entity @s contents with minecraft:melon[minecraft:enchantment_glint_override=true]
