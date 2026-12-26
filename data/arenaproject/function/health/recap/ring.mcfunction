#########################################################
## Chiamata da arenaproject:match/overtime/ring/damage ##
## Esecutore: il giocatore colpito, danno in ap.temp   ##
## Danno Anello nel riepilogo della morte              ##
#########################################################

data modify storage arenaproject:game_memory recap set value {who:"",what:"Danno Anello"}
execute store result storage arenaproject:game_memory recap.ID int 1 run scoreboard players get @s ap.ID
execute store result storage arenaproject:game_memory recap.damage int 1 run scoreboard players get @s ap.temp
function arenaproject:health/recap/add with storage arenaproject:game_memory recap

# Colpo mortale (anello chiuso)
execute if score @s ap.stat.current_health matches ..0 run function arenaproject:health/recap/ring_kill with storage arenaproject:game_memory recap
data remove storage arenaproject:game_memory recap
