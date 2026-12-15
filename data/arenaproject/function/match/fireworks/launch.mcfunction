###########################################################
## Chiamata da arenaproject:tick/match_stopwatches       ##
## (arenaproject:match/round_break, ogni 10 tick)        ##
## Esecutore e posizione: un vincitore del round         ##
## Prepara un punto a caso tra 8 e 16 blocchi dal        ##
## vincitore e ci fa partire un fuoco d'artificio        ##
###########################################################

# Punto di partenza: 3 blocchi sopra il vincitore (sarà la quota massima per spreadplayers)
summon marker ~ ~3 ~ {Tags:["fireworks.point"]}

# Quota massima, direzione, distanza e durata del volo
execute as @e[type=marker,tag=fireworks.point,limit=1] store result storage arenaproject:game_memory fireworks.under int 1 run data get entity @s Pos[1]
execute as @e[type=marker,tag=fireworks.point,limit=1] store result entity @s Rotation[0] float 1 run random value 0..359
execute store result storage arenaproject:game_memory fireworks.distance int 1 run random value 8..16
execute store result storage arenaproject:game_memory fireworks.life int 1 run random value 15..30

# Colore a caso: rosso acceso, verde chiaro o giallo ambrato
execute store result storage arenaproject:game_memory fireworks.pick int 1 run random value 0..2
execute if data storage arenaproject:game_memory fireworks{pick:0} run data modify storage arenaproject:game_memory fireworks.color set value 16718362
execute if data storage arenaproject:game_memory fireworks{pick:1} run data modify storage arenaproject:game_memory fireworks.color set value 9502608
execute if data storage arenaproject:game_memory fireworks{pick:2} run data modify storage arenaproject:game_memory fireworks.color set value 16760576

# Spostamento, appoggio a terra e lancio
execute as @e[type=marker,tag=fireworks.point,limit=1] run function arenaproject:match/fireworks/place with storage arenaproject:game_memory fireworks

# Pulizia
kill @e[type=marker,tag=fireworks.point]
data remove storage arenaproject:game_memory fireworks
