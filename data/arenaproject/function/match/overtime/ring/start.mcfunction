################################################################
## Chiamata da arenaproject:match/overtime/start              ##
## Anello dell'overtime: quadrato grande quanto la mappa      ##
## che si stringe di 0,75 blocchi al secondo per lato         ##
## attorno a un punto a caso (ring_centers), fino a 0x0.      ##
## Stato in arenaproject:game_memory ring: x, z (blocco       ##
## centrale), w, e, n, s (distanza delle pareti dall'angolo   ##
## nord-ovest del blocco centrale, in QUARTI di blocco: a 0x0 ##
## sono -2, 2, -2, 2, il centro del blocco), poi              ##
## i valori calcolati da ring/draw e ring/box                 ##
################################################################

# Dati della mappa, poi il punto (4 per mappa)
data remove storage arenaproject:game_memory ring
data modify storage arenaproject:game_memory ring set from storage arenaproject:map_data current.ring
execute store result storage arenaproject:game_memory ring.i int 1 run random value 0..3
function arenaproject:match/overtime/ring/center with storage arenaproject:game_memory ring

# Distanze di partenza: i bordi della mappa
execute store result storage arenaproject:game_memory ring.w int 1 run compute default integer arenaproject:match/overtime/ring/start/w
execute store result storage arenaproject:game_memory ring.e int 1 run compute default integer arenaproject:match/overtime/ring/start/e
execute store result storage arenaproject:game_memory ring.n int 1 run compute default integer arenaproject:match/overtime/ring/start/n
execute store result storage arenaproject:game_memory ring.s int 1 run compute default integer arenaproject:match/overtime/ring/start/s

# Pareti
function arenaproject:match/overtime/ring/summon with storage arenaproject:game_memory ring
function arenaproject:match/overtime/ring/draw
function arenaproject:match/overtime/ring/box
