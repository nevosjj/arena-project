###################################################################
## Chiamata da arenaproject:health/recap/hit || recap/ring       ##
## Esecutore: chi subisce il danno                               ##
## Macro: arenaproject:game_memory recap (ID, who, what, damage) ##
## Somma il colpo alla sua voce e ai totali                      ##
###################################################################

$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].recap run data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap set value {total:0,count:0,hits:[]}
$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits[{who:"$(who)",what:"$(what)"}] run data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits append value {who:"$(who)",what:"$(what)",damage:0,count:0}

$execute store result score @s ap.temp run data get storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits[{who:"$(who)",what:"$(what)"}].damage
$scoreboard players add @s ap.temp $(damage)
$execute store result storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits[{who:"$(who)",what:"$(what)"}].damage int 1 run scoreboard players get @s ap.temp
$execute store result score @s ap.temp run data get storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits[{who:"$(who)",what:"$(what)"}].count
scoreboard players add @s ap.temp 1
$execute store result storage arenaproject:game_memory players[{ID:$(ID)}].recap.hits[{who:"$(who)",what:"$(what)"}].count int 1 run scoreboard players get @s ap.temp
$execute store result score @s ap.temp run data get storage arenaproject:game_memory players[{ID:$(ID)}].recap.total
$scoreboard players add @s ap.temp $(damage)
$execute store result storage arenaproject:game_memory players[{ID:$(ID)}].recap.total int 1 run scoreboard players get @s ap.temp
$execute store result score @s ap.temp run data get storage arenaproject:game_memory players[{ID:$(ID)}].recap.count
scoreboard players add @s ap.temp 1
$execute store result storage arenaproject:game_memory players[{ID:$(ID)}].recap.count int 1 run scoreboard players get @s ap.temp
scoreboard players reset @s ap.temp
