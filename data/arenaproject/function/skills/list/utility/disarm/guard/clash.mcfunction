########################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/parry/read     ##
## Macro: arenaproject:game_memory disarm_parry (by = ID di chi para) ##
## Le spade incrociate scattano in fuori; al tick dopo guard/tick le  ##
## fa tornare                                                         ##
########################################################################

$execute as @e[type=item_display,tag=disarm.blade] if data entity @s data{ID:$(by)} run tag @s add disarm.clash
execute as @e[type=item_display,tag=disarm.clash] run data merge entity @s {start_interpolation:0,interpolation_duration:0,transformation:{scale:[1.6f,1.6f,1.6f]}}
