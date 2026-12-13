#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore: il caster                                    ##
#############################################################

# Feedback
playsound block.piston.extend hostile @a ~ ~ ~ 2 0.8

# Tag di sicurezza
tag @s add switch_user

# Target
execute as @e[type=marker,tag=switch.marker,distance=..2,limit=1,sort=nearest] at @s \
    run function arenaproject:skills/list/utility/switch/target with entity @s data

# Rimozione tag di sicurezza
tag @s remove switch_user
