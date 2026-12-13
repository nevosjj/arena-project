##########################################################
## Chiamata da arenaproject:recording/dialog/pages/*    ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:recording_view (dialog)          ##
## Mostra il dialog costruito nella pagina              ##
## e poi svuota la pagina (non serve più)               ##
##########################################################

$dialog show @s $(dialog)
function arenaproject:recording/dialog/clean
