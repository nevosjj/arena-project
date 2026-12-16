#####################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/damage_consequence ##
## Esecutore e posizione: la vittima | attaccante: damage.dealer                   ##
## Zanna: fangs.n curve di Bézier quadratiche dalla vittima (P0)                   ##
## all'attaccante (P2), scostate di lato in modo simmetrico.                       ##
## Lo scostamento cresce verso il centro (P1): le linee si aprono                  ##
## come unghie. Larghezze w0, w1, w2 in blocchi (qui sotto)                        ##
#####################################################################################

# Punti base: vittima (v0) e attaccante (v2)
data modify storage arenaproject:game_memory fangs.v0.x set from entity @s Pos[0]
data modify storage arenaproject:game_memory fangs.v0.y set from entity @s Pos[1]
data modify storage arenaproject:game_memory fangs.v0.z set from entity @s Pos[2]
data modify storage arenaproject:game_memory fangs.v2.x set from entity @a[tag=damage.dealer,limit=1] Pos[0]
data modify storage arenaproject:game_memory fangs.v2.y set from entity @a[tag=damage.dealer,limit=1] Pos[1]
data modify storage arenaproject:game_memory fangs.v2.z set from entity @a[tag=damage.dealer,limit=1] Pos[2]

# Direzione laterale (s, orizzontale, lunga 1): un marker un blocco a sinistra della linea vittima-attaccante
execute facing entity @a[tag=damage.dealer,limit=1] feet run summon marker ^1 ^ ^ {Tags:["crimson_fangs.side"]}
data modify storage arenaproject:game_memory fangs.m.x set from entity @e[type=marker,tag=crimson_fangs.side,limit=1] Pos[0]
data modify storage arenaproject:game_memory fangs.m.z set from entity @e[type=marker,tag=crimson_fangs.side,limit=1] Pos[2]
kill @e[type=marker,tag=crimson_fangs.side]
data modify storage arenaproject:game_memory fangs.s.x set compute default float arenaproject:skills/crimson_fangs/s_x
data modify storage arenaproject:game_memory fangs.s.z set compute default float arenaproject:skills/crimson_fangs/s_z

# Forma: larghezza della zanna (w0 vittima, w1 centro, w2 attaccante), piega laterale (r) e altezza (h) casuali, uguali per tutte le linee
data modify storage arenaproject:game_memory fangs merge value {j:0,w0:0.3f,w1:0.8f,w2:0.45f}
data modify storage arenaproject:game_memory fangs.r set compute default float {type:"minecraft:uniform",min:-1.5,max:1.5}
data modify storage arenaproject:game_memory fangs.h set compute default float {type:"minecraft:uniform",min:0.8,max:2.0}

# Linee
function arenaproject:skills/list/offensive/crimson_fangs/visual/line
