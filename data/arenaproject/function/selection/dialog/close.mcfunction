################################################################
## Chiamata da arenaproject:selection/dialog/route (codice 7) ##
## Esecutore: il giocatore                                    ##
## Chiudi dell'Hub (anche ESC): risponde al client e,         ##
## se era un cambio admin, chiude anche la selezione          ##
## (il trigger non viene riabilitato da dialog/nav)           ##
################################################################

function arenaproject:selection/dialog/release
tag @s[tag=selection.admin] remove selecting
tag @s remove selection.admin
