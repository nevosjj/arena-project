#######################################################################################
## Chiamata da arenaproject:skills/list/offensive/freeze_breath/setup e da sé stessa ##
## Esecutore e posizione: il marker | Rotazione: il caster                           ##
## Storage: arenaproject:game_memory tempFreezingBreath                              ##
## Formula chiusa al passo k (provider arenaproject:skills/freeze_breath/*):         ##
##   angolo = startAngle + twist * (k - 1)                                           ##
##   x = growth * k * cos(angolo) | y = growth * k * sin(angolo)                     ##
##   range = max(minRange, rangeGrowth * k)                                          ##
##   (danno: prima un cilindro di raggio minRange, poi il cono. Le particelle no)    ##
#######################################################################################

# Passo attuale
data modify storage arenaproject:game_memory tempFreezingBreath.k set compute default integer arenaproject:skills/freeze_breath/next_k

# Posizione locale della particella e raggio del danno
data modify storage arenaproject:game_memory tempFreezingBreath.x set compute default float arenaproject:skills/freeze_breath/x
data modify storage arenaproject:game_memory tempFreezingBreath.y set compute default float arenaproject:skills/freeze_breath/y
data modify storage arenaproject:game_memory tempFreezingBreath.range set compute default float arenaproject:skills/freeze_breath/range

# Particelle, blocco, danno e avanzamento lungo la visuale
function arenaproject:skills/list/offensive/freeze_breath/step with storage arenaproject:game_memory tempFreezingBreath

# Caso base: k >= steps
execute if predicate arenaproject:skills/freeze_breath/finished run return run data remove storage arenaproject:game_memory tempFreezingBreath

# Ricorsione
execute at @s run function arenaproject:skills/list/offensive/freeze_breath/recursion
