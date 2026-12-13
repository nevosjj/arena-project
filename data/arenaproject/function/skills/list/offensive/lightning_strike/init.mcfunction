#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore: il caster                                    ##
#############################################################

# Feedback sonoro
playsound block.crafter.craft ui @s ~ ~ ~ 2 1

# Target
execute as @e[type=marker,tag=lightning_strike.marker,distance=..2,limit=1,sort=nearest] at @s \
    run function arenaproject:skills/list/offensive/lightning_strike/target with entity @s data
