###################################################################
## Chiamata da match:events/end_selection                        ##
## Avvia il ciclo dei potenziamenti del round. Fasi (stopwatch): ##
## match:powerup/cycle    attesa, poi annuncio                   ##
## match:powerup/incoming powerupWarning secondi di anteprima,   ##
##                        poi comparsa                           ##
## match:powerup/life     5s in campo, poi scadenza              ##
## Dopo raccolta o scadenza riparte match:powerup/cycle (non in  ##
## overtime).                                                    ##
###################################################################

# Attesa prima dell'annuncio: powerupTimer - powerupWarning
# (powerupTimer = secondi tra la fine di un potenziamento e la comparsa del successivo)
data modify storage arenaproject:match_data/1v1 list.1v1.powerupWait set compute default integer match:powerup/wait

# Conto alla rovescia dell'anteprima: powerupWarning - 3, - 2, - 1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown1 set compute default integer match:powerup/countdown/1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown2 set compute default integer match:powerup/countdown/2
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown3 set compute default integer match:powerup/countdown/3

# Stopwatch
stopwatch remove match:powerup/cycle
stopwatch remove match:powerup/incoming
stopwatch remove match:powerup/life
stopwatch create match:powerup/cycle

# Sidebar
function match:display/powerup/none
