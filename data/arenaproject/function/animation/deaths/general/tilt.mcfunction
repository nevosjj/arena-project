#############################################################
## Chiamata da incineration, blood_burst, impaled, balloon ##
## Esecutore: un attore con data (mannequin o marker)      ##
## Macro: lo e hi (asse verticale, centesimi: 0 0 = asse   ##
## orizzontale), min e max (metà dell'angolo, centesimi    ##
## di radiante)                                            ##
## Rotazione a caso: quaternione in deathHead.turn (e in   ##
## data.turn). Chi chiama lo usa e toglie deathHead        ##
#############################################################

data modify storage arenaproject:game_memory deathHead set value {axis:[0f,0f,0f],turn:[]}
execute store result storage arenaproject:game_memory deathHead.axis[0] float 0.01 run random value -100..100
$execute store result storage arenaproject:game_memory deathHead.axis[1] float 0.01 run random value $(lo)..$(hi)
execute store result storage arenaproject:game_memory deathHead.axis[2] float 0.01 run random value -100..100
$execute store result storage arenaproject:game_memory deathHead.angle float 0.01 run random value $(min)..$(max)
function arenaproject:animation/deaths/standard/turn
