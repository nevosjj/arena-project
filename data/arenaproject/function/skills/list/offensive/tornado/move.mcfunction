###################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick   ##
## e da tornado/setup (partenza a 0.8 blocchi)                   ##
## Esecutore e posizione: il marker, girato nella sua direzione  ##
## Macro: speed (blocchi per passo)                              ##
## Segue il terreno: cade se sotto è vuoto, sale gradini di al   ##
## massimo 1 blocco. Contro un muro più alto si ferma per sempre ##
###################################################################

# Vuoto sotto: cade e non avanza
execute if block ~ ~-0.01 ~ #arenaproject:skills/raycast run return run function arenaproject:skills/list/offensive/tornado/fall

# Passo libero (piedi e blocco sopra liberi)
$execute positioned ^ ^ ^$(speed) if block ~ ~ ~ #arenaproject:skills/raycast if block ~ ~1 ~ #arenaproject:skills/raycast run return run tp @s ~ ~ ~

# Gradino di 1 blocco
$execute positioned ^ ^ ^$(speed) positioned ~ ~1 ~ align y if block ~ ~ ~ #arenaproject:skills/raycast if block ~ ~1 ~ #arenaproject:skills/raycast run return run tp @s ~ ~ ~

# Muro: resta qui fino alla fine
tag @s add tornado.stopped
