################################################
## Chiamata da animation/deaths/standard/tick ##
## Esecutore e posizione: la testa            ##
## Fine: scoppia in una nuvola di polvere     ##
################################################

playsound entity.chicken.egg player @a ~ ~ ~ 2 1.2
playsound entity.villager.death player @a ~ ~ ~ 2 1.5
particle poof ~ ~0.3 ~ 0.15 0.15 0.15 0.08 12 force
particle firework ~ ~0.3 ~ 0 0 0 0.15 25 force
function arenaproject:animation/deaths/general/remove
