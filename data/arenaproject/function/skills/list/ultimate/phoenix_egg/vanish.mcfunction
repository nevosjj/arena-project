####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick ##
## Esecutore e posizione: l'evocazione                            ##
## Fine senza distruzione: durata finita, proprietario            ##
## uscito o morto senza rinascita                                 ##
####################################################################

playsound block.fire.extinguish player @a ~ ~ ~ 1 0.8
particle large_smoke ~ ~0.6 ~ 0.3 0.4 0.3 0.02 15 force

function arenaproject:skills/list/ultimate/phoenix_egg/parts_kill
function arenaproject:summon/kill
