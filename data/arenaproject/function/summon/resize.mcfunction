#########################################################################
## Chiamata dalle evocazioni che cambiano dimensione (es. cow_horde)   ##
## Uso: function arenaproject:summon/resize {width, height}            ##
## Esecutore: l'evocazione (hitbox)                                    ##
#########################################################################

$data merge entity @s {width:$(width)f,height:$(height)f}
