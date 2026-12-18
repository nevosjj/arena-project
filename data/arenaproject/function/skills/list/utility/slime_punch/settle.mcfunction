################################################################
## Chiamata da arenaproject:tick/skills, il tick dopo la fine ##
## Esecutore: il caster. Toglie la spinta extra               ##
################################################################

tag @s remove slime_punch.spent
attribute @s minecraft:attack_knockback modifier remove arenaproject:slime_punch/knockback
