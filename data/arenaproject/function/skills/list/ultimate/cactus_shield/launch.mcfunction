#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/burst ##
## Esecutore: una spina o il fiore                                   ##
## La spina si stacca e vola in fuori fino al raggio del danno       ##
## (5 blocchi in 5 tick, li interpola il client), poi sparisce       ##
## (cactus_shield/flight)                                            ##
#######################################################################

execute if entity @s[tag=cactus_shield.flower] run return run kill @s
tag @s add cactus_shield.flying
scoreboard players set @s ap.animation 7
data modify entity @s transformation.translation[2] set value 4.5f
data merge entity @s {start_interpolation:0,interpolation_duration:5}
