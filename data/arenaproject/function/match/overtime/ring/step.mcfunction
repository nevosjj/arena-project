#################################################################
## Chiamata da arenaproject:match/overtime/neon (ogni secondo) ##
## Veleno e avviso a chi è fuori, poi le pareti avanzano di    ##
## mezzo blocco. Ogni parete si ferma a 3x3 attorno al blocco  ##
## centrale                                                    ##
#################################################################

# Dove sono arrivate le pareti
function arenaproject:match/overtime/ring/box

# Fuori: veleno, e avviso rinfrescato (dura poco più di un secondo)
execute as @a[tag=overtime.outside] if score @s ap.stat.current_health matches 2.. at @s run function arenaproject:match/overtime/poison
execute as @a[tag=overtime.outside] run function arenaproject:match/overtime/ring/outside

# Già 3x3
execute if data storage arenaproject:game_memory ring{w:2,e:4,n:2,s:4} run return 0

# Avanzamento
execute store result storage arenaproject:game_memory ring.w int 1 run compute default integer arenaproject:match/overtime/ring/next/w
execute store result storage arenaproject:game_memory ring.e int 1 run compute default integer arenaproject:match/overtime/ring/next/e
execute store result storage arenaproject:game_memory ring.n int 1 run compute default integer arenaproject:match/overtime/ring/next/n
execute store result storage arenaproject:game_memory ring.s int 1 run compute default integer arenaproject:match/overtime/ring/next/s
function arenaproject:match/overtime/ring/draw
