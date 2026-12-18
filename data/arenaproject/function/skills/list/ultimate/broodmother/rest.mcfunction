####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore e posizione: l'evocazione a terra                    ##
## A round finito il ragno resta fermo                            ##
####################################################################

execute if data storage arenaproject:game_memory round{ended:1b} run return 0

scoreboard players remove @s ap.counter.ultimate 1
execute if score @s ap.counter.ultimate matches ..0 run function arenaproject:skills/list/ultimate/broodmother/jump with entity @s data
