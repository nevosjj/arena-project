#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/brood ##
## Esecutore e posizione: il ragno madre ucciso                    ##
## Macro: game_memory broodmother.child (width, height, health,    ##
## yaw = dove guardava la madre, turn = 0, 120 o 240 gradi)        ##
## Un figlio, 0.3 sopra la madre, lanciato in alto verso           ##
## yaw + turn (broodmother/setup_child)                            ##
#####################################################################

execute positioned ~ ~0.3 ~ run function arenaproject:summon/create with storage arenaproject:game_memory broodmother.child
$execute positioned ~ ~0.3 ~ rotated $(yaw) -50 rotated ~$(turn) ~ as @e[type=interaction,tag=summon.new,distance=..0.1,limit=1] run function arenaproject:skills/list/ultimate/broodmother/setup_child with storage arenaproject:game_memory broodmother.child
