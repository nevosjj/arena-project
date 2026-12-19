###############################################################
## Chiamata da arenaproject:powerup/types/<tipo>/start       ##
## Posizione: il giocatore                                   ##
## Macro: arenaproject:game_memory temporary.band (ID, type, ##
## particle). Un solo marker per giocatore e tipo            ##
###############################################################

$kill @e[type=marker,tag=powerup.band,nbt={data:{ID:$(ID),type:"$(type)"}}]
$summon marker ~ ~ ~ {Tags:["powerup.band"],data:{ID:$(ID),type:"$(type)",particle:"$(particle)"}}
