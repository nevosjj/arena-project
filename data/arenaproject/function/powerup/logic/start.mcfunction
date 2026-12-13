#########################################################################
## Chiamata da arenaproject:match/round/end_selection                  ##
## Avvia il ciclo dei potenziamenti del round. Fasi (stopwatch):       ##
## arenaproject:powerup/cycle    attesa, poi annuncio                  ##
## arenaproject:powerup/incoming powerupWarning secondi di anteprima,  ##
##                                     poi comparsa                    ##
## arenaproject:powerup/life     5s in campo, poi scadenza             ##
## Dopo raccolta o scadenza riparte arenaproject:powerup/cycle (non in ##
## overtime).                                                          ##
#########################################################################

# Attesa prima dell'annuncio: powerupTimer - powerupWarning
# (powerupTimer = secondi tra la fine di un potenziamento e la comparsa del successivo)
data modify storage arenaproject:match_data/1v1 list.1v1.powerupWait set compute default integer arenaproject:powerup/wait

# Conto alla rovescia dell'anteprima: powerupWarning - 3, - 2, - 1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown1 set compute default integer arenaproject:powerup/countdown/1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown2 set compute default integer arenaproject:powerup/countdown/2
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown3 set compute default integer arenaproject:powerup/countdown/3

# Stopwatch
stopwatch remove arenaproject:powerup/cycle
stopwatch remove arenaproject:powerup/incoming
stopwatch remove arenaproject:powerup/life
stopwatch create arenaproject:powerup/cycle

# Sidebar
function arenaproject:powerup/display/none
