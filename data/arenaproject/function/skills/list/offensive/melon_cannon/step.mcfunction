########################################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/tick, due volte a tick ##
## Esecutore: il melone                                                               ##
## Mezzo passo: movimento, scia, colpo (il targeting misura dai                       ##
## piedi: 0,9 più in basso), poi il muro o il pavimento toccato                       ##
########################################################################################

function arenaproject:skills/list/offensive/melon_cannon/physics/move

# Scia di succo, sempre uguale (non davanti agli occhi di chi lancia)
execute if score @s ap.temp matches 2.. at @s run particle dust{color:[0.9,0.16,0.18],scale:1.0} ~ ~ ~ 0.12 0.12 0.12 0 2 force

# Colpo (melon_cannon/damage_consequence lo rompe)
execute at @s positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_damage_single with entity @s data
execute if entity @s[tag=melon_cannon.broken] run return 0

# Rimbalzi
execute if entity @s[tag=melon_cannon.wall] at @s run function arenaproject:skills/list/offensive/melon_cannon/wall with entity @s data
execute if entity @s[tag=melon_cannon.floor] at @s run function arenaproject:skills/list/offensive/melon_cannon/floor
