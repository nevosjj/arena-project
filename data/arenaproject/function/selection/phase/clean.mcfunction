#######################################################################
## Chiamata da arenaproject:selection/phase/stop                     ##
## || arenaproject:match/round/new || arenaproject:match/end/cleanup ##
## Pulizia degli storage della selezione: pagina                     ##
## (view) e dati dei tipi (types, ricaricati da                      ##
## arenaproject:data/selection_types alla prossima pagina).          ##
## Vuoto, lo storage arenaproject:selection sparisce                 ##
#######################################################################

data remove storage arenaproject:selection view
data remove storage arenaproject:selection types
