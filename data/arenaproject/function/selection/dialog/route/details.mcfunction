#########################################################################
## Chiamata da arenaproject:selection/dialog/route (codici 2100..2499) ##
## Tipo t = (codice / 100) % 10, indice i = codice % 100               ##
## Come route/ability, ma apre la pagina sui dettagli                  ##
#########################################################################

data modify storage arenaproject:selection view.details set value 1b
function arenaproject:selection/dialog/route/ability
