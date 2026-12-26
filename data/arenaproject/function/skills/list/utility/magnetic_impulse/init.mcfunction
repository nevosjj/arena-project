#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore: il caster                                    ##
#############################################################

# Feedback visivo
summon marker ~ ~0.5 ~ {Tags:["magnetic_impulse.visual"]}
execute as @e[type=marker,distance=..4,tag=magnetic_impulse.visual,sort=nearest,limit=1] at @s run function arenaproject:skills/list/utility/magnetic_impulse/callee_visual

# Cerchio del raggio, ai piedi (il marker è un blocco più in alto)
execute as @e[type=marker,distance=..4,tag=magnetic_impulse.marker,limit=1,sort=nearest] at @s positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/ground_ring/show with entity @s data

# Teletrasporto
execute as @e[type=marker,distance=..4,tag=magnetic_impulse.marker,limit=1,sort=nearest] at @s run function arenaproject:skills/list/utility/magnetic_impulse/teleport with entity @s data

# Uccisione marker
kill @e[type=marker,distance=..2,tag=magnetic_impulse.marker,limit=1,sort=nearest]
