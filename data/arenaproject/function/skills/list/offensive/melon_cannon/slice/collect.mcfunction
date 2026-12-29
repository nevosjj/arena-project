############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/slice/tick ##
## Esecutore e posizione: la fetta | Macro: xp                            ##
## Chi la raccoglie ha il tag melon_cannon.eater                          ##
############################################################################

$execute as @a[tag=melon_cannon.eater] at @s run function arenaproject:skills/list/offensive/melon_cannon/slice/gain {xp:$(xp)}
tag @a[tag=melon_cannon.eater] remove melon_cannon.eater
particle item{item:"minecraft:melon_slice"} ~ ~ ~ 0.1 0.1 0.1 0.08 10 force
function arenaproject:skills/list/offensive/melon_cannon/remove
