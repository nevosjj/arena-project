#####################################################################
## Chiamata da grapple/launch/tick || grapple/drag/tick            ##
## Esecutore e posizione: chi vola                                 ##
## Tag grapple.stopped se è fermo in orizzontale da 2 tick, dopo   ##
## aver preso velocità (grapple.moved: col ritardo di rete succede ##
## qualche tick dopo; mai, se il lancio è quasi verticale)         ##
#####################################################################

execute if predicate arenaproject:skills/grapple/launched run tag @s add grapple.moved
execute unless entity @s[tag=grapple.moved] run return 0
execute unless predicate arenaproject:skills/grapple/stopped run return run scoreboard players set @s ap.grapple.still 0
scoreboard players add @s ap.grapple.still 1
execute if score @s ap.grapple.still matches 2.. run tag @s add grapple.stopped
