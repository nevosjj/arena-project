#####################################################
## Chiamata da arenaproject:admin/execution/tick   ##
## Fine dell'anteprima ad arena libera: via le      ##
## entità dei giustiziamenti, l'orologio e il flag  ##
#####################################################

function arenaproject:animation/deaths/general/clean
stopwatch remove arenaproject:admin/preview
data remove storage arenaproject:admin preview
