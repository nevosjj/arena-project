#####################################################################
## Chiamata da arenaproject:selection/dialog/route (codici 11..14) ##
## Tipo t = codice - 10                                            ##
#####################################################################

data modify storage arenaproject:selection view.nav set value {i:0}
data modify storage arenaproject:selection view.nav.t set compute default integer arenaproject:selection/nav/type_random
function arenaproject:selection/dialog/load_type with storage arenaproject:selection view.nav
function arenaproject:selection/dialog/random/type with storage arenaproject:selection view.type
