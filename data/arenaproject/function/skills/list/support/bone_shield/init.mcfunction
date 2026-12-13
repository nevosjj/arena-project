#############################################################
## Chiamata da arenaproject:skills/activations/flow/marker ##
## Esecutore: il caster                                    ##
#############################################################

# Tag
tag @s add skill.bone_shield

# Setup
execute as @e[type=marker,distance=..4,tag=bone_shield.marker] at @s run function arenaproject:skills/list/support/bone_shield/setup with entity @s data
