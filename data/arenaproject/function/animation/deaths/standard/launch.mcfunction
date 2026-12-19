#############################################################
## Chiamata da animation/deaths/standard/head              ##
## Esecutore e posizione: la testa appena nata             ##
## Direzione: lontano dall'uccisore (death.killer), a caso ##
## dentro un cono di 35° per lato, verso l'alto. Senza     ##
## uccisore una direzione qualsiasi                        ##
#############################################################

tag @s remove death.head_new

# Direzione
execute store result storage arenaproject:game_memory deathHead.yaw float 1 run random value 0..359
execute if entity @a[tag=death.killer] facing entity @a[tag=death.killer,limit=1] feet run rotate @s ~180 0
execute if entity @a[tag=death.killer] store result score @s ap.temp run data get entity @s Rotation[0]
execute if entity @a[tag=death.killer] store result score @s ap.temp2 run random value -35..35
execute if entity @a[tag=death.killer] store result storage arenaproject:game_memory deathHead.yaw float 1 run scoreboard players operation @s ap.temp += @s ap.temp2

# Velocità
execute store result storage arenaproject:game_memory deathHead.speed float 0.01 run random value 42..60
data modify storage arenaproject:game_memory deathHead.motion set value [0d,0d,0d]
execute store result storage arenaproject:game_memory deathHead.motion[0] double 0.001 run compute default float arenaproject:animation/head/motion_x 1000
execute store result storage arenaproject:game_memory deathHead.motion[1] double 0.01 run random value 38..52
execute store result storage arenaproject:game_memory deathHead.motion[2] double 0.001 run compute default float arenaproject:animation/head/motion_z 1000
data modify entity @s Motion set from storage arenaproject:game_memory deathHead.motion
data remove storage arenaproject:game_memory deathHead

# Rotazione
scoreboard players set @s ap.temp 900
function arenaproject:animation/deaths/standard/new_spin
