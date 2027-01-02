#####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/drag/start ##
## Esecutore: l'arrivo (grapple.dock). A metà tra i due punti      ##
## di storage grapple_flight (launch/measure)                      ##
#####################################################################

execute store result storage arenaproject:game_memory grapple_flight.mx double 0.001 run compute default float arenaproject:skills/grapple/middle/x 1000
execute store result storage arenaproject:game_memory grapple_flight.my double 0.001 run compute default float arenaproject:skills/grapple/middle/y 1000
execute store result storage arenaproject:game_memory grapple_flight.mz double 0.001 run compute default float arenaproject:skills/grapple/middle/z 1000
data modify entity @s Pos[0] set from storage arenaproject:game_memory grapple_flight.mx
data modify entity @s Pos[1] set from storage arenaproject:game_memory grapple_flight.my
data modify entity @s Pos[2] set from storage arenaproject:game_memory grapple_flight.mz
