###################################################
## Chiamata da animation/deaths/standard/armor   ##
## Esecutore: il pezzo appena nato               ##
## Spinta in una direzione casuale, verso l'alto ##
###################################################

execute store result entity @s Motion[0] double 0.01 run random value -22..22
execute store result entity @s Motion[1] double 0.01 run random value 25..42
execute store result entity @s Motion[2] double 0.01 run random value -22..22
tag @s remove death.armor_new
