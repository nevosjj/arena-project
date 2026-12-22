##########################################################
## Chiamata da arenaproject:outfit/setup                ##
## Macro: arenaproject:lobby temp.cosmetics (hat)       ##
## Il cappello prende il posto dell'impostazione Testa: ##
## temp.head = block della scelta nel catalogo. Scelta  ##
## fuori catalogo: non trova niente, resta la Testa     ##
##########################################################

$data modify storage arenaproject:outfit temp.head set from storage arenaproject:cosmetics catalog[{id:"hat"}].choices[{id:"$(hat)"}].block
