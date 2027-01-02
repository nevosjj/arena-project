#########################################################
## Chiamata da grapple/reward/tick || grapple/clear || ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset ##
## Esecutore: il giocatore                             ##
#########################################################

scoreboard players reset @s ap.grapple.boost
attribute @s minecraft:movement_speed modifier remove arenaproject:grapple/speed
