############################################################################################
## Chiamata da arenaproject:tick/match_stopwatches (se arenaproject:powerup/cycle esiste) ##
## Macro: arenaproject:match_data mode (powerupWait, powerupDeadline)                     ##
## Finita l'attesa annuncia il potenziamento, se fa in tempo a                            ##
## vivere tutto (anteprima + permanenza) prima dell'overtime.                             ##
############################################################################################

# Troppo tardi: resta in attesa finché l'overtime non ferma il ciclo (powerup/logic/stop).
# Senza orologio dell'overtime (admin/main/no_overtime) il ciclo va avanti normalmente
$execute if stopwatch arenaproject:match/overtime $(powerupDeadline).. run return fail

$execute if stopwatch arenaproject:powerup/cycle $(powerupWait).. run function arenaproject:powerup/logic/announce
