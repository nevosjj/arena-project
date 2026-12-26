###############################################################
## Chiamata da arenaproject:skills/activations/flow/marker   ##
## Esecutore e posizione: il caster                          ##
## L'uovo nasce fino a distance blocchi più avanti, in       ##
## orizzontale, e resta fermo lì: il marker dell'abilità     ##
## percorre la strada (phoenix_egg/path) e si ferma 1 blocco ##
## sopra i piedi di chi ci rinascerà: è la base della        ##
## hitbox. Poi l'evocazione è autonoma                       ##
###############################################################

# Strada (dai piedi del caster, dove guarda)
tag @e[type=marker,tag=phoenix_egg.marker,distance=..2,limit=1,sort=nearest] add phoenix_egg.placing
execute as @e[type=marker,tag=phoenix_egg.placing,limit=1] run function arenaproject:skills/list/ultimate/phoenix_egg/path with entity @s data

# Evocazione (hitbox)
execute as @e[type=marker,tag=phoenix_egg.placing,limit=1] at @s run function arenaproject:summon/create with entity @s data

# Setup sull'evocazione appena creata
execute at @e[type=marker,tag=phoenix_egg.placing,limit=1] as @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/setup with entity @s data

# Il marker non serve più
kill @e[type=marker,tag=phoenix_egg.placing]
