##########################################################
## Chiamata da arenaproject:recording/dialog/pages/*    ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:recording_view (dialog)          ##
## Mostra il dialog costruito nella pagina              ##
## e poi svuota la pagina (non serve più)               ##
##########################################################

$dialog show @s $(dialog)
function nevlobby:api/stalk_page {storage:"arenaproject:recording_view",path:"dialog"}
function arenaproject:recording/dialog/clean
