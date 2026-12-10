###########################################################
## Chiamata da selection:dialog/route (codici 100..499)  ##
## Tipo t = (codice / 100) % 10, indice i = codice % 100 ##
###########################################################

data modify storage arenaproject:selection view.nav set value {}
data modify storage arenaproject:selection view.nav.t set compute default integer selection:nav/type_ability
data modify storage arenaproject:selection view.nav.i set compute default integer selection:nav/index
function selection:dialog/load_type with storage arenaproject:selection view.nav
function selection:dialog/pages/ability with storage arenaproject:selection view.type
