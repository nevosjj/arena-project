####################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/explode ##
## Esecutore e posizione: l'evocazione | Macro: id (oggetto)      ##
## Oggetto solo estetico: non si raccoglie, non si unisce agli    ##
## altri (PickupDelay 32767) e sparisce da solo dopo 30 tick      ##
## senza suoni né particelle (Age 5970 su 6000)                   ##
####################################################################

$summon item ~ ~0.7 ~ {PickupDelay:32767,Age:5970s,Tags:["cow_horde.drop","cow_horde.new"],Item:{id:"minecraft:$(id)",count:1}}
execute as @e[type=item,tag=cow_horde.new,distance=..1,limit=1] run function arenaproject:skills/list/utility/cow_horde/drop_motion
