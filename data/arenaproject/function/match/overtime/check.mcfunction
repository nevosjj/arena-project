#############################################################################################
## Chiamata da arenaproject:tick/match_stopwatches (se arenaproject:match/overtime esiste) ##
## Macro: arenaproject:match_data mode (overtime, overtimeDamage)                          ##
## Dopo "overtime" secondi dall'apertura dei cancelli attiva                               ##
## l'overtime.                                                                             ##
#############################################################################################

$execute if stopwatch arenaproject:match/overtime $(overtime).. run function arenaproject:match/overtime/start with storage arenaproject:match_data mode
