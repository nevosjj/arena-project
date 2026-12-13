## Caso base
execute if score @s ap.temp matches 24.. run return run kill @s

# Tp
tp @s ~ ~ ~ ~15 ~

# Particella
execute facing ^ ^ ^10000 run particle minecraft:large_smoke ~ ~0.25 ~ ^ ^ ^1000000 0.0000005 0

# Aumento
scoreboard players add @s ap.temp 1

# Ricorsione
execute at @s run function arenaproject:skills/list/offensive/flame_sword/visual_smoke