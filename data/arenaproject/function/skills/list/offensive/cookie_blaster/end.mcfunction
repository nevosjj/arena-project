########################################################################
## Chiamata da arenaproject:skills/list/offensive/cookie_blaster/tick ##
## Esecutore e posizione: il biscotto                                 ##
## A vuoto: contro un blocco, o a fine volo                           ##
########################################################################

scoreboard players reset @s
kill @s
particle smoke ~ ~ ~ 0.05 0.05 0.05 0.05 5 force
particle cloud ~ ~ ~ 0 0 0 0.1 1 force
playsound block.grass.break ambient @a ~ ~ ~ 2 2
playsound block.anvil.fall ambient @a ~ ~ ~ 2 0
particle item{item:"minecraft:cookie"} ~ ~ ~ 0.1 0.1 0.1 0.15 15 force