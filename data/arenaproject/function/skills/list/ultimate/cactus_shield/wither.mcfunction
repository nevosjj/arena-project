######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/tick ##
## Esecutore e posizione: il caster, morto o a round finito         ##
## Le spine cadono senza fare danni                                 ##
######################################################################

execute store result storage arenaproject:game_memory cactus_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/ultimate/cactus_shield/remove with storage arenaproject:game_memory cactus_end
data remove storage arenaproject:game_memory cactus_end
function arenaproject:skills/list/ultimate/cactus_shield/stop
