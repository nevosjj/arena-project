###############################################
## Chiamata da animation/deaths/balloon/tick ##
## Esecutore e posizione: il marker          ##
## Sbuffo, poi via display e marker          ##
###############################################

particle poof ~ ~ ~ 0.15 0.1 0.15 0.03 10 force
playsound entity.chicken.egg player @a ~ ~ ~ 1 1.2
kill @e[type=item_display,tag=death.bal_part,distance=..0.1]
kill @s
