##############################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/projectile_tick ##
## Esecutore: il proiettile a vuoto                                         ##
## Innocuo (neanche il Tornado lo respinge): cade e sparisce poco dopo      ##
##############################################################################

tag @s add squid_ink.spent
tag @s remove projectile
scoreboard players set @s ap.temp 0
data modify entity @s Motion set value [0.0d,-0.1d,0.0d]
