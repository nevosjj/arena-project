#######################################################################
## Chiamata da arenaproject:selection/dialog/route (codici 100..499) ##
## || arenaproject:selection/dialog/route/details (2100..2499)       ##
## Tipo t = (codice / 100) % 10, indice i = codice % 100             ##
#######################################################################

data modify storage arenaproject:selection view.nav set value {}
data modify storage arenaproject:selection view.nav.t set compute default integer arenaproject:selection/nav/type_ability
data modify storage arenaproject:selection view.nav.i set compute default integer arenaproject:selection/nav/index
function arenaproject:selection/dialog/load_type with storage arenaproject:selection view.nav
function arenaproject:selection/dialog/pages/ability with storage arenaproject:selection view.type
