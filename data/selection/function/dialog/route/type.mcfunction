##########################################################
## Chiamata da selection:dialog/route (codici 2..5)     ##
## Tipo t = codice - 1                                  ##
##########################################################

data modify storage selection:view nav set value {i:0}
data modify storage selection:view nav.t set compute default integer selection:nav/type_page
function selection:dialog/load_type with storage selection:view nav
function selection:dialog/pages/type with storage selection:view type
