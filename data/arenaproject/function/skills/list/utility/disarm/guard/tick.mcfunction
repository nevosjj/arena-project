########################################################################
## Chiamata da arenaproject:tick/skills, dopo disarm/tick             ##
## Esecutore e posizione: una spada della guardia                     ##
## Macro: i suoi data (ID)                                            ##
## Segue il caster. Al primo tick si incrocia; dopo una parata scatta ##
## in fuori (guard/clash) e qui torna al suo posto.                   ##
## Guardia finita: sparisce                                           ##
########################################################################

$execute unless entity @a[tag=disarm.guard,scores={ap.ID=$(ID)}] run return run function arenaproject:effects/disarm/sword/remove
$execute at @a[tag=disarm.guard,scores={ap.ID=$(ID)},limit=1] run tp @s ~ ~1 ~

execute if entity @s[tag=disarm.clash] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{scale:[1.1f,1.1f,1.1f]}}
tag @s remove disarm.clash

execute if entity @s[tag=disarm.crossed] run return 0
tag @s add disarm.crossed
data modify entity @s transformation.left_rotation set from entity @s data.cross
data merge entity @s {start_interpolation:0,interpolation_duration:3}
