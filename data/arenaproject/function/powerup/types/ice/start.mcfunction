###################################################################
## Chiamata da arenaproject:powerup/types/ice/pick               ##
## Esecutore: il giocatore                                       ##
## Dà il tag powerup.ice (letto da health/auxiliary/attack_hurt) ##
## e crea la fascia di fiocchi di neve                           ##
###################################################################

tag @s add powerup.ice

# Fascia
data modify storage arenaproject:game_memory temporary.band set value {type:"ice",particle:"snowflake"}
execute store result storage arenaproject:game_memory temporary.band.ID int 1 run scoreboard players get @s ap.ID
execute at @s run function arenaproject:powerup/band/summon with storage arenaproject:game_memory temporary.band
data remove storage arenaproject:game_memory temporary.band

# Feedback
execute at @s run playsound entity.player.hurt_freeze player @a ~ ~ ~ 2 0.8
execute at @s run playsound block.amethyst_cluster.break player @a ~ ~ ~ 2 0.7
