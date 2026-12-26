#############################################################
## Chiamata da arenaproject:tick/match_stopwatches         ##
## (se arenaproject:powerup/life esiste)                   ##
## Macro: arenaproject:match_data mode (powerupDuration)   ##
## Pozione in campo: dopo powerupDuration secondi sparisce ##
#############################################################

$execute if stopwatch arenaproject:powerup/life $(powerupDuration).. run function arenaproject:powerup/logic/despawn
