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
## (arenaproject:map_data/1v1 temporary)                ##
##########################################################

gamemode spectator @s
tag @s add ap.spectator

execute if stopwatch arenaproject:match/intro 0.. run return run tp @s 114.5 8 26.5 facing 114.5 14 4.5
execute if stopwatch arenaproject:match/stand 0.. run return run tp @s 114.5 9 27.5 facing 114.5 9.5 24.5
function arenaproject:lobby/spectate_tp with storage arenaproject:map_data/1v1 temporary
