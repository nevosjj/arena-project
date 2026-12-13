###############################################################################
## Chiamata da arenaproject:match/events/end_selection                       ##
## Avvia il ciclo dei potenziamenti del round. Fasi (stopwatch):             ##
## arenaproject:match/powerup/cycle    attesa, poi annuncio                  ##
## arenaproject:match/powerup/incoming powerupWarning secondi di anteprima,  ##
##                                     poi comparsa                          ##
## arenaproject:match/powerup/life     5s in campo, poi scadenza             ##
## Dopo raccolta o scadenza riparte arenaproject:match/powerup/cycle (non in ##
## overtime).                                                                ##
###############################################################################

# Attesa prima dell'annuncio: powerupTimer - powerupWarning
# (powerupTimer = secondi tra la fine di un potenziamento e la comparsa del successivo)
data modify storage arenaproject:match_data/1v1 list.1v1.powerupWait set compute default integer arenaproject:match/powerup/wait

# Conto alla rovescia dell'anteprima: powerupWarning - 3, - 2, - 1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown1 set compute default integer arenaproject:match/powerup/countdown/1
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown2 set compute default integer arenaproject:match/powerup/countdown/2
data modify storage arenaproject:match_data/1v1 list.1v1.powerupCountdown3 set compute default integer arenaproject:match/powerup/countdown/3

# Stopwatch
stopwatch remove arenaproject:match/powerup/cycle
stopwatch remove arenaproject:match/powerup/incoming
stopwatch remove arenaproject:match/powerup/life
stopwatch create arenaproject:match/powerup/cycle

# Sidebar
function arenaproject:match/display/powerup/none
