##########################################################
## Chiamata da recording:dialog/pages/*                 ##
## Esecutore: il giocatore                              ##
## Macro: nevlobby:recording_view (dialog)              ##
## Mostra il dialog costruito nella pagina              ##
## e poi svuota la pagina (non serve più)               ##
##########################################################

$dialog show @s $(dialog)
function recording:dialog/clean
