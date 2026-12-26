##############################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/visual/start e da sé stessa ##
## Una linea della zanna per ciclo (j da 0 a n-1)                                           ##
## Scostamento k = j - (n-1)/2: simmetrico, la centrale                                     ##
## c'è solo con n dispari                                                                   ##
##############################################################################################

# Caso base: j >= n
execute if predicate arenaproject:skills/crimson_fangs/lines_done run return 0

# Scostamento della linea
data modify storage arenaproject:game_memory fangs.k set compute default float arenaproject:skills/crimson_fangs/k

# Punti di controllo (arenaproject:skills/crimson_fangs/p*)
data modify storage arenaproject:game_memory bezier.p0.x set compute default float arenaproject:skills/crimson_fangs/p0_x
data modify storage arenaproject:game_memory bezier.p0.y set compute default float arenaproject:skills/crimson_fangs/p0_y
data modify storage arenaproject:game_memory bezier.p0.z set compute default float arenaproject:skills/crimson_fangs/p0_z
data modify storage arenaproject:game_memory bezier.p1.x set compute default float arenaproject:skills/crimson_fangs/p1_x
data modify storage arenaproject:game_memory bezier.p1.y set compute default float arenaproject:skills/crimson_fangs/p1_y
data modify storage arenaproject:game_memory bezier.p1.z set compute default float arenaproject:skills/crimson_fangs/p1_z
data modify storage arenaproject:game_memory bezier.p2.x set compute default float arenaproject:skills/crimson_fangs/p2_x
data modify storage arenaproject:game_memory bezier.p2.y set compute default float arenaproject:skills/crimson_fangs/p2_y
data modify storage arenaproject:game_memory bezier.p2.z set compute default float arenaproject:skills/crimson_fangs/p2_z

# Curva: t = tStart + i * tStep, per i da 0 a points-1
data modify storage arenaproject:game_memory bezier merge value {i:0,points:32,tStart:0.015625f,tStep:0.03125f}
function arenaproject:skills/list/offensive/crimson_fangs/visual/curve

# Linea successiva
data modify storage arenaproject:game_memory fangs.j set compute default integer arenaproject:skills/crimson_fangs/next_j
function arenaproject:skills/list/offensive/crimson_fangs/visual/line
