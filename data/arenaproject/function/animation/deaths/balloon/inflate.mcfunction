############################################################
## Chiamata da animation/deaths/balloon/tick              ##
## Esecutore e posizione: il marker | Macro: a, b (scala  ##
## della testa: larghezza e altezza), c, d (decorazione), ##
## y (filo, sotto la testa)                               ##
## Uno scatto in 3 tick: prima schiacciata, poi tonda     ##
############################################################

$execute as @e[type=item_display,tag=death.bal_skin,distance=..0.1] run data modify entity @s transformation.scale set value [$(a)f,$(b)f,$(a)f]
$execute as @e[type=item_display,tag=death.bal_hat,distance=..0.1] run data modify entity @s transformation.scale set value [$(c)f,$(d)f,$(c)f]
execute as @e[type=item_display,tag=death.bal_string,distance=..0.1] run data modify entity @s transformation.scale set value [0.6f,0.9f,0.6f]
$execute as @e[type=item_display,tag=death.bal_string,distance=..0.1] run data modify entity @s transformation.translation set value [0f,$(y)f,0f]
execute as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s interpolation_duration set value 3
execute as @e[type=item_display,tag=death.bal_part,distance=..0.1] run data modify entity @s start_interpolation set value 0
