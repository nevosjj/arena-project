##########################################################
## Chiamata da nevlobby:match/call_spectate (API        ##
## spectate)                                            ##
## Esecutore: il giocatore che guarda la partita        ##
## Modalità spettatore e tag ap.spectator (lo usano     ##
## presentazione e stand, sempre insieme a              ##
## gamemode=spectator: chi torna in lobby non è più     ##
## spettatore). Durante la presentazione o lo stand     ##
## della vittoria va sullo stand, se no sul punto       ##
## spectate della mappa                                 ##
## (arenaproject:map_data current)                      ##
##########################################################

gamemode spectator @s
tag @s add ap.spectator

execute if stopwatch arenaproject:match/intro 0.. in arenaproject:world run return run tp @s 0.5 58 2.5 facing 0.5 64 -19.5
execute if stopwatch arenaproject:match/stand 0.. in arenaproject:world run return run tp @s 0.5 59 3.5 facing 0.5 59.5 0.5
execute in arenaproject:world run function arenaproject:lobby/spectate_tp with storage arenaproject:map_data current
