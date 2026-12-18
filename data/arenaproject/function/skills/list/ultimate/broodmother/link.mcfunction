####################################################################
## Chiamata da broodmother/setup_mother e broodmother/setup_child ##
## Esecutore: l'evocazione                                        ##
## Numero di collegamento (ap.summon.link) fra hitbox e ragno:    ##
## i ragni possono stare uno sopra l'altro, la distanza non       ##
## basta. Contatore in game_memory broodmother                    ##
## (tolto a fine partita da arenaproject:match/end/cleanup)       ##
####################################################################

execute store result score @s ap.summon.link run data get storage arenaproject:game_memory broodmother.link
scoreboard players add @s ap.summon.link 1
execute store result storage arenaproject:game_memory broodmother.link int 1 run scoreboard players get @s ap.summon.link
