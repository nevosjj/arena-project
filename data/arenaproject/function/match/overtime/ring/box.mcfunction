##############################################################
## Chiamata da arenaproject:match/overtime/ring/start|step  ##
## Zona sicura in game_memory ring: bw, bn (distanze ovest  ##
## e nord, in blocchi), dx, dz (lati - 1, per i selettori). ##
## È dove le pareti sono arrivate ora: mentre scorrono      ##
## verso la prossima posizione resta indietro di mezzo      ##
## blocco al massimo, a favore del giocatore                ##
##############################################################

execute store result storage arenaproject:game_memory ring.bw double 0.5 run data get storage arenaproject:game_memory ring.w
execute store result storage arenaproject:game_memory ring.bn double 0.5 run data get storage arenaproject:game_memory ring.n
execute store result storage arenaproject:game_memory ring.dx double 0.5 run compute default integer arenaproject:match/overtime/ring/box/x
execute store result storage arenaproject:game_memory ring.dz double 0.5 run compute default integer arenaproject:match/overtime/ring/box/z
