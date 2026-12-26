###########################################################
## Chiamata da arenaproject:match/round/team_check,      ##
## per ogni perdente del round                           ##
## Era all'ultima vita (2 di max_health): la partita è   ##
## finita, anche se la vittoria arriva dopo l'animazione ##
###########################################################

execute store result storage arenaproject:sky life int 1 run attribute @s max_health base get
execute if data storage arenaproject:sky {life:1} run function arenaproject:sky/victory
execute if data storage arenaproject:sky {life:2} run function arenaproject:sky/victory
data remove storage arenaproject:sky life
