############################################################
## Chiamata da arenaproject:load/load ||                  ##
## arenaproject:lobby/setup                               ##
## Tiene caricati i chunk della mappa (4x4, solo quelli), ##
## sempre: così la presentazione può piazzare lo stand    ##
## subito. Si può chiamare più volte. Senza la dimensione ##
## (mondo non riavviato) non fa niente                    ##
############################################################

execute in arenaproject:world run forceload add -25 -25 27 26
