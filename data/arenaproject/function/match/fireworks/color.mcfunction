##########################################################
## Chiamata da arenaproject:match/fireworks/launch ||   ##
## arenaproject:match/fireworks/burst                   ##
## Colore a caso in arenaproject:game_memory            ##
## fireworks.color: rosso acceso, verde chiaro o        ##
## giallo ambrato                                       ##
##########################################################

execute store result storage arenaproject:game_memory fireworks.pick int 1 run random value 0..2
execute if data storage arenaproject:game_memory fireworks{pick:0} run data modify storage arenaproject:game_memory fireworks.color set value 16718362
execute if data storage arenaproject:game_memory fireworks{pick:1} run data modify storage arenaproject:game_memory fireworks.color set value 9502608
execute if data storage arenaproject:game_memory fireworks{pick:2} run data modify storage arenaproject:game_memory fireworks.color set value 16760576
