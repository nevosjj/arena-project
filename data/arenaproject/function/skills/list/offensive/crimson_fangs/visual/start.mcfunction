#########################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/damage_consequence     ##
## Esecutore e posizione: la vittima (giocatore o evocazione)                          ##
## Attaccante: damage.dealer                                                           ##
## Zanna: fangs.n curve di Bézier quadratiche tra la vittima (P0) e l'attaccante (P2). ##
## Il centro (P1) è tutto da un lato, sinistro o destro a caso: la curva si apre fino  ##
## a 2 blocchi dalla linea dritta e poi rientra. Le linee stanno una sopra l'altra, in ##
## modo simmetrico, più aperte al centro, come unghie. Misure in blocchi (qui sotto)   ##
#########################################################################################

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

# Altezza del colpo sulla vittima: 1 blocco, metà hitbox per le evocazioni
data modify storage arenaproject:game_memory fangs.y0 set value 1.0f
execute if entity @s[type=interaction] store result storage arenaproject:game_memory fangs.y0 float 0.0005 run data get entity @s height 1000

# Forma: distanza in altezza tra le linee (w0 vittima, w1 centro, w2 attaccante), lato della curva (r) e altezza (h), uguali per tutte le linee
# r sposta il punto di controllo: la curva passa a metà, quindi 4 = 2 blocchi dalla linea dritta. Sinistra o destra a caso
data modify storage arenaproject:game_memory fangs merge value {j:0,w0:0.3f,w1:0.8f,w2:0.45f,r:4.0f}
execute if predicate {type:"minecraft:random_chance",chance:0.5} run data modify storage arenaproject:game_memory fangs.r set value -4.0f
data modify storage arenaproject:game_memory fangs.h set compute default float {type:"minecraft:uniform",min:0.0,max:0.4}

# Linee
function arenaproject:skills/list/offensive/crimson_fangs/visual/line
