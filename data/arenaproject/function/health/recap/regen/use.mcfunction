################################################################
## Chiamata da arenaproject:health/recap/regen/pulse ||       ##
## arenaproject:health/regeneration/drain, e da sé stessa     ##
## Esecutore: il giocatore (score ap.temp)                    ##
## Macro: ID, amount                                          ##
## Toglie amount HP dalla prima fonte in coda. Finita quella, ##
## il resto passa alla successiva                             ##
################################################################

$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].regen[0] run return 0

$execute store result score @s ap.temp run data get storage arenaproject:game_memory players[{ID:$(ID)}].regen[0].left
$scoreboard players remove @s ap.temp $(amount)

# Ne resta
$execute if score @s ap.temp matches 1.. store result storage arenaproject:game_memory players[{ID:$(ID)}].regen[0].left int 1 run scoreboard players get @s ap.temp
execute if score @s ap.temp matches 1.. run return run scoreboard players reset @s ap.temp

# Fonte finita
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].regen[0]
execute if score @s ap.temp matches 0 run return run scoreboard players reset @s ap.temp
$data modify storage arenaproject:game_memory regen_use set value {ID:$(ID)}
execute store result storage arenaproject:game_memory regen_use.amount int -1 run scoreboard players get @s ap.temp
scoreboard players reset @s ap.temp
function arenaproject:health/recap/regen/use with storage arenaproject:game_memory regen_use
data remove storage arenaproject:game_memory regen_use
