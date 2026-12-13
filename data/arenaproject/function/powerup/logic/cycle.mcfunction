############################################################################################
## Chiamata da arenaproject:tick/match_stopwatches (se arenaproject:powerup/cycle esiste) ##
## Macro: arenaproject:match_data/1v1 list.1v1 (powerupWait)                              ##
## Finita l'attesa annuncia il potenziamento.                                             ##
############################################################################################

$execute if stopwatch arenaproject:powerup/cycle $(powerupWait).. run function arenaproject:powerup/logic/announce
