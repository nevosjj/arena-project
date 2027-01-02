##########################################################
## Chiamata da arenaproject:selection/dialog/pages/*    ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:selection view (dialog)          ##
## Mostra il dialog costruito nella pagina, con il      ##
## pannello scuro dietro (arenaproject:selection/panel) ##
## e poi svuota la pagina (non serve più)               ##
##########################################################

$dialog show @s $(dialog)
function arenaproject:selection/panel/open
function nevlobby:api/stalk_page {storage:"arenaproject:selection",path:"view.dialog"}
function arenaproject:selection/dialog/clean
