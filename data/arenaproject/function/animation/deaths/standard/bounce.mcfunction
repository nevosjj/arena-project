##########################################################
## Chiamata da animation/deaths/standard/tick           ##
## Esecutore e posizione: la testa                      ##
## ap.temp = forza del colpo (velocità cambiata, x1000) ##
## Più è forte, più il suono è forte e grave, e più     ##
## polvere si alza. La testa cambia rotazione           ##
##########################################################

execute if entity @s[tag=death.head_still] on passengers run data modify entity @s interpolation_duration set value 2
tag @s remove death.head_still
execute if score @s ap.temp matches 1301.. run scoreboard players set @s ap.temp 1300

execute store result storage arenaproject:game_memory deathHead.volume float 0.0015 run scoreboard players get @s ap.temp
scoreboard players set @s ap.temp2 2000
execute store result storage arenaproject:game_memory deathHead.pitch float 0.001 run scoreboard players operation @s ap.temp2 -= @s ap.temp
execute store result storage arenaproject:game_memory deathHead.dust int 0.02 run scoreboard players get @s ap.temp
function arenaproject:animation/deaths/standard/bounce_feedback with storage arenaproject:game_memory deathHead

function arenaproject:animation/deaths/standard/new_spin
