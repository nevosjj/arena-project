##########################################################
## Chiamata da selection:dialog/route (codici 11..14)   ##
## Tipo t = codice - 10                                 ##
##########################################################

data modify storage selection:view nav set value {i:0}
data modify storage selection:view nav.t set compute default integer selection:nav/type_random
function selection:dialog/load_type with storage selection:view nav
function selection:dialog/random/type with storage selection:view type
