##############################################################################
## Chiamata da arenaproject:effects/weakness/apply || tick (scade una voce) ##
## Esecutore: il giocatore indebolito                                       ##
## Toglie le voci scadute e ricalcola i tre punteggi da quelle rimaste      ##
##############################################################################

execute store result storage arenaproject:game_memory weakness.ID int 1 run scoreboard players get @s ap.ID
execute store result storage arenaproject:game_memory weakness.now int 1 run time query gametime
function arenaproject:effects/weakness/take with storage arenaproject:game_memory weakness

scoreboard players set @s ap.effect.weakness 0
scoreboard players set @s ap.effect.weakened 0
scoreboard players set @s ap.effect.weakness_next 2147483647
function arenaproject:effects/weakness/loop

data remove storage arenaproject:game_memory weakness
scoreboard players reset @s ap.temp
execute if score @s ap.effect.weakened matches ..0 run function arenaproject:effects/weakness/end
function arenaproject:health/auxiliary/actionbar
