#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore: il caster                                    ##
#############################################################

# Feedback
playsound minecraft:entity.guardian.death voice @a ~ ~ ~ 2 1

# Imposta obiettivo del setup
tag @s add flame_sword.setup

# Settaggio statistiche
execute as @e[type=marker,distance=..4,limit=1,tag=flame_sword.marker] at @s run function arenaproject:skills/list/offensive/flame_sword/setup with entity @s data

# Dai tag identificante del flame_sword
tag @s add flame_sword.energy

# Uccisione marker abilità
kill @e[type=marker,distance=..2,sort=nearest,limit=1,tag=flame_sword.marker]
