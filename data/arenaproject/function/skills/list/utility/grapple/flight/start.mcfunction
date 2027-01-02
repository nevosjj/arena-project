###############################################################
## Chiamata da arenaproject:skills/list/utility/grapple/pull ##
## Esecutore e posizione: il giocatore                       ##
## Senza peso né attrito (li rimette flight/stop)            ##
###############################################################

function arenaproject:skills/list/utility/grapple/flight/stop
attribute @s minecraft:gravity modifier add arenaproject:grapple/flight -1 add_multiplied_total
attribute @s minecraft:air_drag_modifier modifier add arenaproject:grapple/flight -1 add_multiplied_total
attribute @s minecraft:friction_modifier modifier add arenaproject:grapple/flight -1 add_multiplied_total

playsound item.trident.riptide_2 player @a ~ ~ ~ 1.5 1.1
playsound item.crossbow.loading_end player @a ~ ~ ~ 2 0.6
particle cloud ~ ~0.3 ~ 0.3 0.1 0.3 0.08 12 force
