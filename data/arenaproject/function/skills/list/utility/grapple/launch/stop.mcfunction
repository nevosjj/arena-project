###############################################################
## Chiamata da grapple/end || launch/player || grapple/clear ##
## Esecutore: chi vola. Torna normale                        ##
###############################################################

tag @s remove grapple.flying
tag @s remove grapple.moved
tag @s remove grapple.stopped
scoreboard players reset @s ap.grapple.still
attribute @s minecraft:air_drag_modifier modifier remove arenaproject:grapple/flight
attribute @s minecraft:friction_modifier modifier remove arenaproject:grapple/flight
