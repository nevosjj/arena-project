#####################################################
## Chiamata da animation/deaths/impaled/tick       ##
## Esecutore e posizione: il marker                ##
## La testa schizza in alto (4.6 sopra il terreno) ##
#####################################################

function arenaproject:animation/deaths/general/tilt {lo:-100,hi:100,min:20,max:60}
function arenaproject:animation/deaths/impaled/heads {y:4.6,d:8}
playsound entity.firework_rocket.launch player @a ~ ~1 ~ 1 1.6
