##############################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/projectile_tick ##
## Esecutore e posizione: il proiettile                                     ##
## Sparisce (a segno, o a fine caduta) con un piccolo sbuffo di crit        ##
##############################################################################

particle crit ~ ~ ~ 0.15 0.15 0.15 0 3 force

scoreboard players reset @s
kill @s
