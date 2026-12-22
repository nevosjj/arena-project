##########################################################
## Chiamata da incineration/launch                      ##
## Esecutore e posizione: l'entità da lanciare (nello   ##
## start: il tag death.killer è ancora di chi uccide)   ##
## deathHead.yaw = lontano dall'uccisore, a caso dentro ##
## un cono di 35° per lato. Senza uccisore: a caso      ##
## (come standard/launch)                               ##
##########################################################

execute store result storage arenaproject:game_memory deathHead.yaw float 1 run random value 0..359
execute if entity @a[tag=death.killer] facing entity @a[tag=death.killer,limit=1] feet run rotate @s ~180 0
execute if entity @a[tag=death.killer] store result score @s ap.temp run data get entity @s Rotation[0]
execute if entity @a[tag=death.killer] store result score @s ap.temp2 run random value -35..35
execute if entity @a[tag=death.killer] store result storage arenaproject:game_memory deathHead.yaw float 1 run scoreboard players operation @s ap.temp += @s ap.temp2
