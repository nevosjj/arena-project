#################################################################
## Chiamata da arenaproject:match/overtime/ring/start|step     ##
## Zona sicura in game_memory ring: bw, bn (angolo nord-ovest  ##
## rispetto al blocco centrale, in blocchi, con il segno), dx, ##
## dz (lati - 1, per i selettori: sotto 1 blocco restano a 0). ##
## È dove le pareti sono arrivate ora: mentre scorrono         ##
## verso la prossima posizione resta indietro di tre quarti di ##
## blocco al massimo, a favore del giocatore.                  ##
## closed:1b quando l'anello è chiuso                          ##
#################################################################

execute store result storage arenaproject:game_memory ring.bw double -0.25 run data get storage arenaproject:game_memory ring.w
execute store result storage arenaproject:game_memory ring.bn double -0.25 run data get storage arenaproject:game_memory ring.n
execute store result storage arenaproject:game_memory ring.dx double 0.25 run compute default integer arenaproject:match/overtime/ring/box/x
execute store result storage arenaproject:game_memory ring.dz double 0.25 run compute default integer arenaproject:match/overtime/ring/box/z

# Un lato è arrivato a 0: non c'è più posto dentro (ring/tick e ring/damage_tick)
execute store result storage arenaproject:game_memory ring.side int 1 run compute default integer arenaproject:match/overtime/ring/side
execute if data storage arenaproject:game_memory ring{side:0} run data modify storage arenaproject:game_memory ring.closed set value 1b
