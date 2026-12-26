##################################################################
## Chiamata da arenaproject:match/overtime/neon (ogni secondo)  ##
## Avviso a chi è fuori, poi le pareti avanzano (ring/next/*),  ##
## ognuna in proporzione alla sua strada. All'ultimo passo sono ##
## tutte al centro del blocco centrale: 0x0. Il Danno Anello è  ##
## a parte: arenaproject:match/overtime/ring/damage_tick        ##
##################################################################

# Dove sono arrivate le pareti
function arenaproject:match/overtime/ring/box

# Fuori: avviso rinfrescato (dura poco più di un secondo)
execute as @a[tag=overtime.outside] run function arenaproject:match/overtime/ring/outside

# Già 0x0
execute if data storage arenaproject:game_memory ring{closed:1b} run return 0

# Avanzamento
execute store result storage arenaproject:game_memory ring.step int 1 run compute default integer arenaproject:match/overtime/ring/next/step
execute store result storage arenaproject:game_memory ring.w int 1 run compute default integer arenaproject:match/overtime/ring/next/w
execute store result storage arenaproject:game_memory ring.e int 1 run compute default integer arenaproject:match/overtime/ring/next/e
execute store result storage arenaproject:game_memory ring.n int 1 run compute default integer arenaproject:match/overtime/ring/next/n
execute store result storage arenaproject:game_memory ring.s int 1 run compute default integer arenaproject:match/overtime/ring/next/s
function arenaproject:match/overtime/ring/draw
