######################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/hit ##
## Esecutore: l'attaccante, alla sua posizione                      ##
######################################################################

scoreboard players remove @s ap.counter.offensive 1
execute if score @s ap.counter.offensive matches ..0 run return run function arenaproject:skills/list/offensive/crimson_fangs/end
function arenaproject:health/auxiliary/actionbar
