#############################################################################################
## Chiamata da arenaproject:root/ticks/stopwatches (se arenaproject:match/powerup/incoming ##
## esiste)                                                                                 ##
## Macro: arenaproject:match_data/1v1 list.1v1 (powerupWarning,                            ##
##        powerupCountdown1/2/3 = powerupWarning - 3/- 2/- 1)                              ##
## Conto alla rovescia negli ultimi 3 secondi dell'anteprima, poi                          ##
## comparsa a powerupWarning secondi. ap.powerup.countdown sul marker                      ##
## conta i colpi già suonati, così ogni soglia suona una volta sola.                       ##
#############################################################################################

# Fine dell'anteprima
$execute if stopwatch arenaproject:match/powerup/incoming $(powerupWarning).. run return run function arenaproject:match/events/powerup/logic/spawn

# Conto alla rovescia (dal colpo più tardo, uno per tick)
$execute if stopwatch arenaproject:match/powerup/incoming $(powerupCountdown3).. as @e[type=marker,tag=powerup.incoming,scores={ap.powerup.countdown=2}] at @s run return run function arenaproject:match/events/powerup/logic/countdown {pitch:1.26}
$execute if stopwatch arenaproject:match/powerup/incoming $(powerupCountdown2).. as @e[type=marker,tag=powerup.incoming,scores={ap.powerup.countdown=1}] at @s run return run function arenaproject:match/events/powerup/logic/countdown {pitch:1.12}
$execute if stopwatch arenaproject:match/powerup/incoming $(powerupCountdown1).. as @e[type=marker,tag=powerup.incoming,scores={ap.powerup.countdown=0}] at @s run return run function arenaproject:match/events/powerup/logic/countdown {pitch:1.0}
