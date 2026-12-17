#####################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/tick     ##
## Esecutore e posizione: l'evocazione, girata nella sua direzione ##
## Macro: speed (blocchi per tick), probe (muso: metà larghezza)   ##
## Segue il terreno: cade se sotto è vuoto, sale solo i mezzi      ##
## gradini (lastre basse, o dalla lastra a un blocco pieno).       ##
## Contro qualsiasi altro ostacolo esplode                         ##
#####################################################################

# Vuoto sotto: cade e non avanza
execute if block ~ ~-0.01 ~ #arenaproject:skills/raycast run return run function arenaproject:skills/list/utility/cow_horde/fall

# Altezza attuale (su una lastra bassa o no)
tag @s remove cow_horde.half
execute if block ~ ~ ~ #minecraft:slabs[type=bottom] run tag @s add cow_horde.half

# Muso: davanti c'è un muro
$execute positioned ^ ^ ^$(probe) store result score @s ap.temp run function arenaproject:skills/list/utility/cow_horde/check
execute if score @s ap.temp matches 0 run return run function arenaproject:skills/list/utility/cow_horde/die

# Passo
$execute positioned ^ ^ ^$(speed) store result score @s ap.temp run function arenaproject:skills/list/utility/cow_horde/check
execute if score @s ap.temp matches 0 run return run function arenaproject:skills/list/utility/cow_horde/die
$execute if score @s ap.temp matches 1 positioned ^ ^ ^$(speed) run return run tp @s ~ ~ ~
$execute positioned ^ ^ ^$(speed) run tp @s ~ ~0.5 ~
