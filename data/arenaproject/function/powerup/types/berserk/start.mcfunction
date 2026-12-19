##########################################################
## Chiamata da arenaproject:powerup/types/berserk/pick  ##
## Esecutore: il giocatore                              ##
## Dà il tag powerup.berserk: finché c'è, i suoi danni  ##
## (melee e abilità) prendono +bonus%                   ##
## (arenaproject:health/damage/berserk). Crea il marker ##
## della fascia con il suo ID.                          ##
##########################################################

# Stato: il tag attiva il +bonus% (arenaproject:health/damage/berserk)
tag @s add powerup.berserk

# Fascia
data modify storage arenaproject:game_memory temporary.band set value {type:"berserk",particle:"dust{color:[0.6,0.03,0.12],scale:0.8}"}
execute store result storage arenaproject:game_memory temporary.band.ID int 1 run scoreboard players get @s ap.ID
execute at @s run function arenaproject:powerup/band/summon with storage arenaproject:game_memory temporary.band
data remove storage arenaproject:game_memory temporary.band

# Feedback
execute at @s run playsound entity.ravager.roar player @a ~ ~ ~ 2 1.7
execute at @s run playsound minecraft:block.trial_spawner.ambient_ominous player @a ~ ~ ~ 2 1.6