###############################################################
## Chiamata da arenaproject:match/overtime/start             ##
## Anello dell'overtime: grande quanto la mappa, si stringe  ##
## attorno a un punto a caso (ring_centers), fino a 0x0.     ##
## Ogni parete ha una velocità proporzionale alla strada che ##
## deve fare: arrivano tutte e 4 insieme, in ring.steps      ##
## secondi (il tempo che ci metterebbe la prima coppia di    ##
## pareti opposte a toccarsi, a 0,75 blocchi al secondo).    ##
## Stato in arenaproject:game_memory ring: x, z (blocco      ##
## centrale), w, e, n, s (distanza delle pareti dall'angolo  ##
## nord-ovest del blocco centrale, in CENTESIMI di blocco: a ##
## 0x0 sono -50, 50, -50, 50, il centro del blocco), w0, e0, ##
## n0, s0 (le stesse alla partenza), step (secondi passati), ##
## poi i valori calcolati da ring/draw e ring/box            ##
###############################################################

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

# Punto di partenza di ogni parete e passi (secondi) per chiudersi: li usano i provider ring/next/*
data modify storage arenaproject:game_memory ring.w0 set from storage arenaproject:game_memory ring.w
data modify storage arenaproject:game_memory ring.e0 set from storage arenaproject:game_memory ring.e
data modify storage arenaproject:game_memory ring.n0 set from storage arenaproject:game_memory ring.n
data modify storage arenaproject:game_memory ring.s0 set from storage arenaproject:game_memory ring.s
data modify storage arenaproject:game_memory ring.step set value 0
execute store result storage arenaproject:game_memory ring.steps int 1 run compute default integer arenaproject:match/overtime/ring/steps

# Pareti
function arenaproject:match/overtime/ring/summon with storage arenaproject:game_memory ring
function arenaproject:match/overtime/ring/draw
function arenaproject:match/overtime/ring/box
