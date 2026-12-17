#################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/drop ##
## Esecutore: l'oggetto appena nato                            ##
## Spinta in una direzione casuale, verso l'alto               ##
#################################################################

execute store result entity @s Motion[0] double 0.01 run random value -15..15
execute store result entity @s Motion[1] double 0.01 run random value 20..35
execute store result entity @s Motion[2] double 0.01 run random value -15..15
tag @s remove cow_horde.new
