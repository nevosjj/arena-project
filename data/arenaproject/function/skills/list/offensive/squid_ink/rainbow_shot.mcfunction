######################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/shoot   ##
## Esecutore: il proiettile appena nato                             ##
## pure:1b -> danno puro (arenaproject:health/types/ability_damage) ##
## Un colore pastello a caso per proiettile                         ##
## Tag squid_ink.rainbow_shot: scia e schizzo colorati              ##
######################################################################

tag @s add squid_ink.rainbow_shot
item replace entity @s contents with glow_ink_sac
data modify entity @s data.pure set value 1b

execute store result score @s ap.temp run random value 1..7
execute if score @s ap.temp matches 1 run data modify entity @s data.color set value [1.0f,0.6f,0.6f]
execute if score @s ap.temp matches 2 run data modify entity @s data.color set value [1.0f,0.78f,0.55f]
execute if score @s ap.temp matches 3 run data modify entity @s data.color set value [1.0f,0.96f,0.6f]
execute if score @s ap.temp matches 4 run data modify entity @s data.color set value [0.65f,0.95f,0.65f]
execute if score @s ap.temp matches 5 run data modify entity @s data.color set value [0.6f,0.93f,0.97f]
execute if score @s ap.temp matches 6 run data modify entity @s data.color set value [0.62f,0.72f,1.0f]
execute if score @s ap.temp matches 7 run data modify entity @s data.color set value [0.85f,0.65f,1.0f]
scoreboard players reset @s ap.temp
