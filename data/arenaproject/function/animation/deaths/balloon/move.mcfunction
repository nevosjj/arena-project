#####################################################
## Chiamata da balloon/rise || zig || dash         ##
## Esecutore: il marker | Posizione: dove andare   ##
## Macro: d (tick del volo, teleport_duration)     ##
## Sposta i display e poi il marker. Restituisce 1 ##
#####################################################

execute at @s run tag @e[type=item_display,tag=death.bal_part,distance=..0.1] add death.bal_move
$execute as @e[type=item_display,tag=death.bal_move] run data modify entity @s teleport_duration set value $(d)
tp @e[type=item_display,tag=death.bal_move] ~ ~ ~
tp @s ~ ~ ~
tag @e[type=item_display,tag=death.bal_move] remove death.bal_move
return 1
