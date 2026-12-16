#############################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/visual/line e da sé stessa ##
## Curva di Bézier quadratica: un punto e una particella per ciclo                         ##
## B(t) = (1-t)^2 * P0 + 2t(1-t) * P1 + t^2 * P2                                           ##
## (arenaproject:skills/math/bezier2/*)                                                    ##
#############################################################################################

# Caso base: i >= points
execute if predicate arenaproject:skills/math/bezier2/finished run return run data remove storage arenaproject:game_memory bezier

# Punto corrente
data modify storage arenaproject:game_memory bezier.pos.x set compute default float arenaproject:skills/math/bezier2/x
data modify storage arenaproject:game_memory bezier.pos.y set compute default float arenaproject:skills/math/bezier2/y
data modify storage arenaproject:game_memory bezier.pos.z set compute default float arenaproject:skills/math/bezier2/z
function arenaproject:skills/list/offensive/crimson_fangs/visual/particle with storage arenaproject:game_memory bezier.pos

# Punto successivo
data modify storage arenaproject:game_memory bezier.i set compute default integer arenaproject:skills/math/bezier2/next_i
function arenaproject:skills/list/offensive/crimson_fangs/visual/curve
