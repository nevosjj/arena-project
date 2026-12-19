################################################################
## Chiamata da arenaproject:animation/deaths/general/play     ##
## Esecutore e posizione: il morto                            ##
## Giustiziamento di base: il corpo sparisce in uno sbuffo, i ##
## pezzi di armatura schizzano via e la testa vola (standard/ ##
## head), rimbalza e rotola finché non scoppia                ##
################################################################

# Sbuffo
particle poof ~ ~0.9 ~ 0.25 0.45 0.25 0.06 30 force
particle cloud ~ ~0.9 ~ 0.2 0.4 0.2 0.04 12 force

# La testa si stappa
playsound entity.chicken.egg player @a ~ ~ ~ 2 0.5
playsound entity.slime.attack player @a ~ ~ ~ 2 1.6
playsound entity.firework_rocket.launch player @a ~ ~ ~ 1.5 1.8

# Armatura
function arenaproject:animation/deaths/standard/armor {slot:"chest",y:"1.1"}
function arenaproject:animation/deaths/standard/armor {slot:"legs",y:"0.7"}
function arenaproject:animation/deaths/standard/armor {slot:"feet",y:"0.3"}

# Testa
function arenaproject:animation/deaths/standard/head
