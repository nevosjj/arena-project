########################################################################
## Chiamata da arenaproject:skills/list/offensive/cookie_blaster/init ##
## Esecutore: il marker | Posizione: gli occhi del caster             ##
## Macro: count (quanti biscotti)                                     ##
########################################################################

# Quantità proiettili
$scoreboard players set @s ap.temp $(count)

# Inizio ricorsione
execute positioned ~ ~-0.5 ~ run function arenaproject:skills/list/offensive/cookie_blaster/recursion