###########################################################
## Chiamata da balloon/rise || zig                       ##
## Esecutore e posizione: il marker | Macro: min, max    ##
## (metà dell'angolo, centesimi di radiante), d (durata) ##
## Testa e decorazione si girano a caso                  ##
###########################################################

$function arenaproject:animation/deaths/general/tilt {lo:-100,hi:100,min:$(min),max:$(max)}
$execute as @e[type=item_display,tag=death.bal_part,tag=!death.bal_string,distance=..0.1] run data modify entity @s interpolation_duration set value $(d)
execute as @e[type=item_display,tag=death.bal_part,tag=!death.bal_string,distance=..0.1] run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
execute as @e[type=item_display,tag=death.bal_part,tag=!death.bal_string,distance=..0.1] run data modify entity @s start_interpolation set value 0
data remove storage arenaproject:game_memory deathHead
