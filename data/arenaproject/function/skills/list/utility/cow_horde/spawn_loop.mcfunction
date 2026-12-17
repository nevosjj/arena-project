#################################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/setup e da se stessa ##
## Esecutore e posizione: il marker (ruotato come lui)                         ##
## Una mucca per giro. Formazione a V con la punta in avanti:                  ##
## off2 = 2i - count + 1 (mezzi posti dal centro, con segno)                   ##
## lato   x = off2 * spacing / 2                                               ##
## avanti z = forward - |off2| * depth / 2                                     ##
## Con un numero pari di mucche non c'è una mucca al centro                    ##
#################################################################################

## Caso base
execute if score @s ap.temp2 >= @s ap.temp run return 0

# off2
scoreboard players operation @s ap.temp3 = @s ap.temp2
scoreboard players operation @s ap.temp3 += @s ap.temp2
scoreboard players operation @s ap.temp3 -= @s ap.temp
scoreboard players add @s ap.temp3 1

# Lato
scoreboard players operation @s ap.counter.support = @s ap.temp3
scoreboard players operation @s ap.counter.support *= @s ap.counter.utility
execute store result storage arenaproject:game_memory cowHorde.x float 0.0005 run scoreboard players get @s ap.counter.support

# Avanti (arretra di |off2| * depth / 2)
scoreboard players operation @s ap.counter.support = @s ap.temp3
scoreboard players operation @s ap.counter.support *= @s ap.counter.utility2
scoreboard players operation @s ap.temp3 = @s ap.duration.utility
execute if score @s ap.counter.support matches 0.. run scoreboard players operation @s ap.temp3 -= @s ap.counter.support
execute if score @s ap.counter.support matches ..-1 run scoreboard players operation @s ap.temp3 += @s ap.counter.support
execute store result storage arenaproject:game_memory cowHorde.z float 0.0005 run scoreboard players get @s ap.temp3

# Mucca
function arenaproject:skills/list/utility/cow_horde/place with storage arenaproject:game_memory cowHorde

# Prossima
scoreboard players add @s ap.temp2 1
function arenaproject:skills/list/utility/cow_horde/spawn_loop
