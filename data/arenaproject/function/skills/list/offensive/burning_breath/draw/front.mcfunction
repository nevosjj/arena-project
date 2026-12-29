################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/flames/front ##
## Macro: x, y, z (punto della spirale)                                       ##
## Il punto si accende: una fiamma e un filo di fumo                          ##
################################################################################

$execute unless predicate arenaproject:skills/burning_breath/behind_wall run particle flame ^$(x) ^$(y) ^$(z) 0.05 0.05 0.05 0.005 1 force
$execute if predicate arenaproject:skills/burning_breath/behind_wall run particle small_flame ^$(x) ^$(y) ^$(z) 0.05 0.05 0.05 0.005 1 force
$particle smoke ^$(x) ^$(y) ^$(z) 0.05 0.05 0.05 0.01 1 force
