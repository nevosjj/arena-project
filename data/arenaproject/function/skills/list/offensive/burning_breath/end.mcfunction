########################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/tick ##
## Esecutore e posizione: il marker                                   ##
## Le fiamme si spengono                                              ##
########################################################################

playsound block.fire.extinguish voice @a ~ ~ ~ 0.4 0.8

scoreboard players reset @s
kill @s
