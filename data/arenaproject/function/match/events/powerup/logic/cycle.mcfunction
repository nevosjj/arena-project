##################################################################################################
## Chiamata da arenaproject:root/ticks/stopwatches (se arenaproject:match/powerup/cycle esiste) ##
## Macro: arenaproject:match_data/1v1 list.1v1 (powerupWait)                                    ##
## Finita l'attesa annuncia il potenziamento.                                                   ##
##################################################################################################

$execute if stopwatch arenaproject:match/powerup/cycle $(powerupWait).. run function arenaproject:match/events/powerup/logic/announce
