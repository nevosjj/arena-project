#####################################################################
## Chiamata da arenaproject:health/math/incoming_damage ||         ##
## arenaproject:summon/incoming_damage                             ##
## Esecutore: chi attacca, indebolito                              ##
## Il colpito ha il tag weakness.victim: il suo ap.incoming_damage ##
## si riduce della percentuale di chi attacca (danno minimo 1)     ##
#####################################################################

execute store result storage arenaproject:game_memory weakness_hit int 1 run scoreboard players get @s ap.effect.weakness
execute as @e[tag=weakness.victim,limit=1] store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/weakness
data remove storage arenaproject:game_memory weakness_hit
