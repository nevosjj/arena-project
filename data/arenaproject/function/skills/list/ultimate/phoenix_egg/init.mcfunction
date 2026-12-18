#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore e posizione: il caster                        ##
## L'uovo nasce all'altezza della testa e resta fermo lì:  ##
## il marker dell'abilità sta 1 blocco sopra i piedi, ed   ##
## è la base della hitbox. Poi l'evocazione è autonoma     ##
#############################################################

# Evocazione (hitbox, vita a colpi)
execute as @e[type=marker,tag=phoenix_egg.marker,distance=..2,limit=1,sort=nearest] at @s run function arenaproject:summon/create with entity @s data

# Setup sull'evocazione appena creata
execute positioned ~ ~1 ~ as @e[type=interaction,tag=summon.new,distance=..1,limit=1,sort=nearest] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/setup with entity @s data

# Il marker non serve più
kill @e[type=marker,tag=phoenix_egg.marker,distance=..2,limit=1,sort=nearest]
