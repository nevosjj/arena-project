#######################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/spawn_loop ##
## Esecutore e posizione: il marker (ruotato come lui)               ##
## Macro: x, z (posto nella V), yaw (direzione di marcia)            ##
#######################################################################

$execute positioned ^$(x) ^ ^$(z) run function arenaproject:skills/list/utility/cow_horde/summon_cow {yaw:$(yaw)}
