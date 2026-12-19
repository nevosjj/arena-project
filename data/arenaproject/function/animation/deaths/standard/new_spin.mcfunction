################################################################
## Chiamata da standard/launch || standard/bounce             ##
## Esecutore: la testa | ap.temp = forza del colpo (200-1300) ##
## Nuova rotazione: asse a caso, più veloce con un colpo più  ##
## forte. data.turn = quanto gira ogni 2 tick (quaternione),  ##
## lo applica animation/deaths/standard/spin                  ##
################################################################

data modify storage arenaproject:game_memory deathHead set value {axis:[0f,0f,0f],turn:[]}
execute store result storage arenaproject:game_memory deathHead.axis[0] float 0.01 run random value -100..100
execute store result storage arenaproject:game_memory deathHead.axis[1] float 0.01 run random value -100..100
execute store result storage arenaproject:game_memory deathHead.axis[2] float 0.01 run random value -100..100

# Metà dell'angolo, in radianti: da 0.07 a 0.45 (cioè da 80 a 520 gradi al secondo)
execute store result storage arenaproject:game_memory deathHead.angle float 0.00035 run scoreboard players get @s ap.temp
function arenaproject:animation/deaths/standard/turn
data remove storage arenaproject:game_memory deathHead
