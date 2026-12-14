#################################################################
## Chiamata da arenaproject:match/overtime/neon (ogni secondo) ##
## Prima il veleno a chi è fuori dall'anello dove si vede ora, ##
## poi le pareti avanzano di 1 blocco. Ogni parete si ferma a  ##
## 3x3 attorno al blocco centrale                              ##
#################################################################

# Veleno
execute store result storage arenaproject:game_memory ring.dx int 1 run compute default integer arenaproject:match/overtime/ring/box/x
execute store result storage arenaproject:game_memory ring.dz int 1 run compute default integer arenaproject:match/overtime/ring/box/z
function arenaproject:match/overtime/ring/poison with storage arenaproject:game_memory ring

# Già 3x3
execute if data storage arenaproject:game_memory ring{w:1,e:2,n:1,s:2} run return 0

# Avanzamento
execute store result storage arenaproject:game_memory ring.w int 1 run compute default integer arenaproject:match/overtime/ring/next/w
execute store result storage arenaproject:game_memory ring.e int 1 run compute default integer arenaproject:match/overtime/ring/next/e
execute store result storage arenaproject:game_memory ring.n int 1 run compute default integer arenaproject:match/overtime/ring/next/n
execute store result storage arenaproject:game_memory ring.s int 1 run compute default integer arenaproject:match/overtime/ring/next/s
function arenaproject:match/overtime/ring/draw
