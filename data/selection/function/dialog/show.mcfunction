##########################################################
## Chiamata da selection:dialog/pages/*                 ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:selection view (dialog)          ##
## Mostra il dialog costruito nella pagina              ##
## e poi svuota la pagina (non serve più)               ##
##########################################################

$dialog show @s $(dialog)
function selection:dialog/clean
