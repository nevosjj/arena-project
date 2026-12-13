#####################################################################################################
## Chiamata dai proiettili (es. arenaproject:skills/list/offensive/cookie_blaster/tick)            ##
## Uso: execute if function arenaproject:skills/auxiliary/wall_check run ...                       ##
## Ritorna 1 se attorno alla posizione c'è un blocco solido (non in #arenaproject:skills/raycast). ##
## Ritorna fail altrimenti.                                                                        ##
#####################################################################################################

# Lati
execute unless block ~0.3 ~ ~ #arenaproject:skills/raycast run return 1
execute unless block ~-0.3 ~ ~ #arenaproject:skills/raycast run return 1
execute unless block ~ ~ ~0.3 #arenaproject:skills/raycast run return 1
execute unless block ~ ~ ~-0.3 #arenaproject:skills/raycast run return 1

# Soffitto e pavimento (un item a terra ha la Y esattamente sulla superficie)
execute unless block ~ ~0.3 ~ #arenaproject:skills/raycast run return 1
execute unless block ~ ~-0.1 ~ #arenaproject:skills/raycast run return 1

return fail
