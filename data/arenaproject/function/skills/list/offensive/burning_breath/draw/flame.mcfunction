##################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/flames/refresh ##
## Macro: x, y, z (punto della spirale)                                         ##
## Fuoco che resta acceso; dietro un muro è più debole                          ##
##################################################################################

$execute unless predicate arenaproject:skills/burning_breath/behind_wall run particle flame ^$(x) ^$(y) ^$(z) 0.05 0.05 0.05 0.002 1 force
$execute if predicate arenaproject:skills/burning_breath/behind_wall run particle small_flame ^$(x) ^$(y) ^$(z) 0.05 0.05 0.05 0.002 1 force
