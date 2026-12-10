##########################################################
## Chiamata da selection:phase/stop                     ##
## || match:events/new_round || match:end/cleanup       ##
## Pulizia degli storage della selezione: pagina        ##
## (view) e dati dei tipi (types, ricaricati da         ##
## selection:load/types alla prossima pagina).          ##
## Vuoto, lo storage arenaproject:selection sparisce    ##
##########################################################

data remove storage arenaproject:selection view
data remove storage arenaproject:selection types
