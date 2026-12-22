###############################################
## Chiamata da animation/deaths/impaled/tick ##
## Esecutore e posizione: il marker          ##
## Via testa, stalagmite e marker            ##
###############################################

kill @e[type=item_display,tag=death.imp_head,distance=..0.1]
kill @e[type=block_display,tag=death.imp_spike,distance=..0.1]
kill @s
