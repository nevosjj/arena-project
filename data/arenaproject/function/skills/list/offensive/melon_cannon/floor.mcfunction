######################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/step ##
## Esecutore e posizione: il melone                                 ##
## Ha toccato terra: nessun danno in più. Tonfo solo se rimbalza    ##
######################################################################

tag @s remove melon_cannon.floor
execute if score @s ap.motion.y1 matches 1.. run playsound block.wood.fall player @a ~ ~ ~ 1.2 0.7
